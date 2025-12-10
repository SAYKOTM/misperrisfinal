from django.shortcuts import render, get_object_or_404, redirect
from django.contrib.auth import authenticate, login as auth_login, logout as auth_logout
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.db import IntegrityError
from django.utils import timezone
from .models import Mascota, Solicitud, Cliente, SolicitudAdopcion
from .forms import LoginForm, ClienteForm, MascotaForm, SolicitudAdopcionForm

# Django REST Framework imports
from rest_framework.decorators import api_view
from rest_framework.response import Response
from rest_framework import status
from .serializers import SolicitudSerializer

# ===============================
#        VISTAS PÚBLICAS
# ===============================

def index(request):
    """Vista principal del sitio."""
    return render(request, 'index.html')


def bienvenida(request):
    """Vista de bienvenida o portada."""
    return render(request, 'bienvenida.html')


def galeria(request):
    """Muestra todas las mascotas disponibles."""
    mascotas = Mascota.objects.all()
    return render(request, 'galeria.html', {'mascotas': mascotas})


def listar_mascotas(request):
    """Muestra todas las mascotas disponibles para adopción."""
    mascotas = Mascota.objects.filter(estado='disponible')
    return render(request, 'listar_mascotas.html', {'mascotas': mascotas})


def quienessomos(request):
    """Página informativa 'Quiénes Somos'."""
    return render(request, 'quienessomos.html')


# ===============================
#    LOGIN CON DJANGO AUTH
# ===============================

def login(request):
    """Inicia sesión usando el sistema de autenticación de Django."""
    
    if request.user.is_authenticated:
        return redirect('galeria')
    
    mensaje = ""
    clase = ""

    if request.method == 'POST':
        form = LoginForm(request.POST)
        if form.is_valid():
            usuario = form.cleaned_data['usuario']
            password = form.cleaned_data['password']

            user = authenticate(request, username=usuario, password=password)

            if user is not None:
                auth_login(request, user)
                messages.success(request, f'¡Bienvenido {user.username}!')
                return redirect('galeria')
            else:
                mensaje = "❌ Usuario o contraseña incorrectos."
                clase = "alert-danger"
        else:
            mensaje = "⚠️ Por favor, corrija los errores del formulario."
            clase = "alert-danger"
    else:
        form = LoginForm()

    return render(request, 'registration/login.html', {
        'form': form, 
        'mensaje': mensaje, 
        'clase': clase
    })


def logout_view(request):
    """Cierra la sesión del usuario."""
    auth_logout(request)
    messages.info(request, 'Has cerrado sesión exitosamente.')
    return redirect('login')


# ===============================
#   SISTEMA DE ADOPCIÓN
# ===============================

@login_required
def crear_solicitud(request, mascota_id):
    """Crear solicitud de adopción - Reserva automáticamente la mascota"""
    mascota = get_object_or_404(Mascota, id=mascota_id)

    # Verificar que la mascota esté disponible
    if mascota.estado != 'disponible':
        messages.error(request, f'❌ Lo sentimos, {mascota.nombre} ya no está disponible.')
        return redirect('listar_mascotas')
    
    # Verificar si ya existe una solicitud activa para esta mascota
    solicitud_existente = SolicitudAdopcion.objects.filter(
        mascota=mascota,
        estado__in=['pendiente', 'aprobada']
    ).first()
    
    if solicitud_existente:
        messages.error(request, f'❌ Ya existe una solicitud activa para {mascota.nombre}.')
        return redirect('listar_mascotas')

    if request.method == "POST":
        form = SolicitudAdopcionForm(request.POST)
        if form.is_valid():
            try:
                solicitud = form.save(commit=False)
                solicitud.mascota = mascota
                solicitud.estado = 'pendiente'
                solicitud.save()
                
                # 🔒 RESERVAR LA MASCOTA
                mascota.estado = 'reservada'
                mascota.save()
                
                messages.success(
                    request, 
                    f'✅ Tu solicitud para adoptar a {mascota.nombre} ha sido enviada. '
                    f'Recibirás una respuesta pronto.'
                )
                return redirect('solicitud_list')
            except IntegrityError:
                messages.error(request, '❌ Esta mascota ya tiene una solicitud activa.')
                return redirect('listar_mascotas')
    else:
        form = SolicitudAdopcionForm()

    return render(request, "solicitud_crear.html", {
        "form": form, 
        "mascota": mascota
    })


@login_required
def solicitud_list(request):
    """Lista todas las solicitudes de adopción"""
    # Si es superusuario, ve todas las solicitudes
    if request.user.is_superuser:
        solicitudes = SolicitudAdopcion.objects.select_related("mascota", "cliente").all()
    else:
        # Usuarios normales solo ven sus solicitudes (si tienen cliente asociado)
        solicitudes = SolicitudAdopcion.objects.select_related("mascota", "cliente").filter(
            email_solicitante=request.user.email
        )
    
    return render(request, 'solicitud_list.html', {'solicitudes': solicitudes})


@login_required
def solicitud_update(request, solicitud_id):
    """Actualizar solicitud (solo para usuarios que no son admin)"""
    solicitud = get_object_or_404(SolicitudAdopcion, id=solicitud_id)
    
    # Solo se puede editar si está pendiente
    if solicitud.estado != 'pendiente':
        messages.error(request, '❌ No puedes editar una solicitud ya procesada.')
        return redirect('solicitud_list')

    if request.method == 'POST':
        form = SolicitudAdopcionForm(request.POST, instance=solicitud)
        if form.is_valid():
            form.save()
            messages.success(request, '✅ Solicitud actualizada correctamente.')
            return redirect('solicitud_list')
    else:
        form = SolicitudAdopcionForm(instance=solicitud)

    return render(request, 'solicitud_form.html', {'form': form, 'solicitud': solicitud})


@login_required
def solicitud_delete(request, solicitud_id):
    """Eliminar/Cancelar solicitud"""
    solicitud = get_object_or_404(SolicitudAdopcion, id=solicitud_id)

    if request.method == 'POST':
        # Liberar la mascota si la solicitud estaba pendiente
        if solicitud.estado == 'pendiente':
            solicitud.mascota.estado = 'disponible'
            solicitud.mascota.save()
        
        solicitud.delete()
        messages.success(request, '✅ Solicitud eliminada correctamente.')
        return redirect('solicitud_list')

    return render(request, 'solicitud_confirm_delete.html', {'solicitud': solicitud})


@login_required
def solicitud_aprobar(request, solicitud_id):
    """Aprobar solicitud de adopción (solo admin)"""
    if not request.user.is_superuser:
        messages.error(request, '❌ No tienes permisos para realizar esta acción.')
        return redirect('solicitud_list')
    
    solicitud = get_object_or_404(SolicitudAdopcion, id=solicitud_id)
    
    if solicitud.estado != 'pendiente':
        messages.error(request, '❌ Esta solicitud ya fue procesada.')
        return redirect('solicitud_list')
    
    if request.method == 'POST':
        solicitud.aprobar()
        messages.success(
            request, 
            f'✅ Solicitud aprobada. {solicitud.mascota.nombre} ha sido adoptado por {solicitud.nombre_solicitante}.'
        )
        return redirect('solicitud_list')
    
    return render(request, 'solicitud_aprobar.html', {'solicitud': solicitud})


@login_required
def solicitud_rechazar(request, solicitud_id):
    """Rechazar solicitud de adopción (solo admin)"""
    if not request.user.is_superuser:
        messages.error(request, '❌ No tienes permisos para realizar esta acción.')
        return redirect('solicitud_list')
    
    solicitud = get_object_or_404(SolicitudAdopcion, id=solicitud_id)
    
    if solicitud.estado != 'pendiente':
        messages.error(request, '❌ Esta solicitud ya fue procesada.')
        return redirect('solicitud_list')
    
    if request.method == 'POST':
        solicitud.rechazar()
        messages.success(
            request, 
            f'✅ Solicitud rechazada. {solicitud.mascota.nombre} está disponible nuevamente.'
        )
        return redirect('solicitud_list')
    
    return render(request, 'solicitud_rechazar.html', {'solicitud': solicitud})


# ===============================
#       CRUD DE CLIENTES
# ===============================

def cliente_create(request):
    """Crea un nuevo cliente."""
    if request.method == 'POST':
        form = ClienteForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, '✅ Cliente registrado correctamente.')
            return redirect('cliente_list')
    else:
        form = ClienteForm()
    return render(request, 'userRegistration.html', {'form': form})


@login_required
def cliente_list(request):
    """Lista todos los clientes registrados."""
    clientes = Cliente.objects.all()
    return render(request, 'cliente_list.html', {'clientes': clientes})


@login_required
def cliente_update(request, cliente_id):
    cliente = get_object_or_404(Cliente, id=cliente_id)

    if request.method == 'POST':
        form = ClienteForm(request.POST, instance=cliente)
        if form.is_valid():
            form.save()
            messages.success(request, '✅ Cliente actualizado correctamente.')
            return redirect('cliente_list')
    else:
        form = ClienteForm(instance=cliente)

    return render(request, 'cliente_form.html', {'form': form, 'cliente': cliente})


@login_required
def cliente_delete(request, cliente_id):
    """Elimina un cliente."""
    cliente = get_object_or_404(Cliente, id=cliente_id)
    if request.method == 'POST':
        cliente.delete()
        messages.success(request, '✅ Cliente eliminado correctamente.')
        return redirect('cliente_list')
    return render(request, 'cliente_confirm_delete.html', {'cliente': cliente})


# ===============================
#       CRUD DE MASCOTAS
# ===============================

@login_required
def mascota_create(request):
    """Crea una nueva mascota."""
    if request.method == 'POST':
        form = MascotaForm(request.POST, request.FILES)
        if form.is_valid():
            form.save()
            messages.success(request, '✅ Mascota agregada correctamente.')
            return redirect('galeria')
    else:
        form = MascotaForm()
    return render(request, 'mascota_form.html', {'form': form})


@login_required
def mascota_update(request, mascota_id):
    """Actualiza los datos de una mascota existente."""
    mascota = get_object_or_404(Mascota, id=mascota_id)
    if request.method == 'POST':
        form = MascotaForm(request.POST, request.FILES, instance=mascota)
        if form.is_valid():
            form.save()
            messages.success(request, '✅ Mascota actualizada correctamente.')
            return redirect('galeria')
    else:
        form = MascotaForm(instance=mascota)
    return render(request, 'mascota_form.html', {'form': form, 'mascota': mascota})


@login_required
def mascota_delete(request, mascota_id):
    """Elimina una mascota."""
    mascota = get_object_or_404(Mascota, id=mascota_id)
    if request.method == 'POST':
        mascota.delete()
        messages.success(request, '✅ Mascota eliminada correctamente.')
        return redirect('galeria')
    return render(request, 'mascota_confirm_delete.html', {'mascota': mascota})


# ===============================
#       API REST SOLICITUDES
# ===============================

@api_view(['GET', 'POST'])
def solicitud_listado(request):
    """API para listar todas las solicitudes o crear una nueva."""
    if request.method == 'GET':
        solicitudes = SolicitudAdopcion.objects.all()
        serializer = SolicitudSerializer(solicitudes, many=True)
        return Response(serializer.data)
    
    if request.method == 'POST':
        serializer = SolicitudSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


@api_view(['GET', 'PUT', 'DELETE'])
def solicitud_detalle(request, pk):
    """API para obtener, actualizar o eliminar una solicitud específica."""
    try:
        solicitud = SolicitudAdopcion.objects.get(id=pk)
    except SolicitudAdopcion.DoesNotExist:
        return Response(
            {'error': 'Solicitud no encontrada'}, 
            status=status.HTTP_404_NOT_FOUND
        )
    
    if request.method == 'GET':
        serializer = SolicitudSerializer(solicitud)
        return Response(serializer.data)
    
    if request.method == 'PUT':
        serializer = SolicitudSerializer(solicitud, data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
    
    if request.method == 'DELETE':
        solicitud.delete()
        return Response(
            {'message': 'Solicitud eliminada correctamente'}, 
            status=status.HTTP_204_NO_CONTENT
        )