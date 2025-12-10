from django.urls import path
from . import views
from .views import solicitud_list, solicitud_update, solicitud_delete, crear_solicitud

urlpatterns = [
    # ===============================
    #       VISTAS PÚBLICAS
    # ===============================
    path('', views.index, name='index'),
    path('galeria/', views.galeria, name='galeria'),
    path('quienessomos/', views.quienessomos, name='quienessomos'),
    path('login/', views.login, name='login'),
    path('logout/', views.logout_view, name='logout'),  # 👈 AGREGADO
    path('mascotas/', views.listar_mascotas, name='listar_mascotas'),
    
    # ===============================
    #       SOLICITUDES DE ADOPCIÓN
    # ===============================
    path('solicitudes/', solicitud_list, name='solicitud_list'),
    path('solicitudes/<int:solicitud_id>/editar/', solicitud_update, name='solicitud_update'),
    path('solicitudes/<int:solicitud_id>/eliminar/', solicitud_delete, name='solicitud_delete'),
    path('solicitudes/<int:solicitud_id>/aprobar/', views.solicitud_aprobar, name='solicitud_aprobar'),  # 👈 NUEVO
    path('solicitudes/<int:solicitud_id>/rechazar/', views.solicitud_rechazar, name='solicitud_rechazar'),  # 👈 NUEVO
    path('solicitud/crear/<int:mascota_id>/', crear_solicitud, name='crear_solicitud'),
    

    # ===============================
    #       CRUD CLIENTES
    # ===============================
    path('registro/', views.cliente_create, name='registro'), 
    path('clientes/', views.cliente_list, name='cliente_list'),
    path('clientes/actualizar/<int:cliente_id>/', views.cliente_update, name='cliente_update'),
    path('clientes/eliminar/<int:cliente_id>/', views.cliente_delete, name='cliente_delete'),

    # ===============================
    #       CRUD MASCOTAS
    # ===============================
    path('mascotas/crear/', views.mascota_create, name='mascota_create'),
    path('mascotas/actualizar/<int:mascota_id>/', views.mascota_update, name='mascota_update'),
    path('mascotas/eliminar/<int:mascota_id>/', views.mascota_delete, name='mascota_delete'),

    # ===============================
    #       API REST SOLICITUDES
    # ===============================
    path('api/solicitudes/', views.solicitud_listado, name='solicitud-listado'),
    path('api/solicitudes/<int:pk>/', views.solicitud_detalle, name='solicitud-detalle'),
]