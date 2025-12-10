from django import forms
from django.core import validators
from django.core.exceptions import ValidationError
from .models import SolicitudAdopcion, Cliente, Mascota


# ===============================
#       FORMULARIO DE LOGIN
# ===============================

class LoginForm(forms.Form):
    usuario = forms.CharField(
        required=True,
        max_length=150,
        label="Usuario",
        widget=forms.TextInput(attrs={
            'class': 'form-control',
            'placeholder': 'Ingresa tu usuario',
            'id': 'id_usuario',
            'autofocus': True
        })
    )
    
    password = forms.CharField(
        required=True,
        max_length=128,
        label="Contraseña",
        widget=forms.PasswordInput(attrs={
            'class': 'form-control',
            'placeholder': 'Ingresa tu contraseña',
            'id': 'id_password'
        })
    )


# ===============================
#       FORMULARIO DE CLIENTE
# ===============================

class ClienteForm(forms.ModelForm):
    class Meta:
        model = Cliente
        fields = ['Run_Cliente', 'Nombre_Cliente', 'Apellido', 'Correo', 'Telefono']
        widgets = {
            'Run_Cliente': forms.TextInput(attrs={'class': 'form-control'}),
            'Nombre_Cliente': forms.TextInput(attrs={'class': 'form-control'}),
            'Apellido': forms.TextInput(attrs={'class': 'form-control'}),
            'Correo': forms.EmailInput(attrs={'class': 'form-control'}),
            'Telefono': forms.TextInput(attrs={'class': 'form-control'}),
        }


# ===============================
#       FORMULARIO DE MASCOTA
# ===============================

class MascotaForm(forms.ModelForm):
    FOTO_CHOICES = [
        ('images/perro1.jpg', 'Perro 1'),
        ('images/perro2.jpg', 'Perro 2'),
        ('images/perro3.jpg', 'Perro 3'),
        ('images/perro4.jpg', 'Perro 4'),
        ('images/perro5.jpg', 'Perro 5'),
        ('images/perro6.jpg', 'Perro 6'),
        ('images/perro7.jpg', 'Perro 7'),
        ('images/perro8.jpg', 'Perro 8'),
        ('images/perro9.jpg', 'Perro 9'),
    ]

    foto = forms.ChoiceField(
        choices=FOTO_CHOICES,
        required=False,
        widget=forms.Select(attrs={'class': 'form-control'})
    )

    class Meta:
        model = Mascota
        fields = ['nombre', 'raza', 'descripcion', 'foto']
        widgets = {
            'nombre': forms.TextInput(attrs={'class': 'form-control'}),
            'raza': forms.TextInput(attrs={'class': 'form-control'}),
            'descripcion': forms.Textarea(attrs={'class': 'form-control', 'rows': 3}),
        }


# ===============================
#   FORMULARIO DE SOLICITUD
# ===============================

class SolicitudAdopcionForm(forms.ModelForm):
    class Meta:
        model = SolicitudAdopcion
        fields = [
            'nombre_solicitante',
            'email_solicitante',
            'telefono_solicitante',
            'motivo',
            'cliente',
        ]
        labels = {
            'nombre_solicitante': 'Nombre del solicitante',
            'email_solicitante': 'Correo electrónico',
            'telefono_solicitante': 'Teléfono',
            'motivo': 'Motivo de adopción',
            'cliente': 'Cliente registrado',
        }
        widgets = {
            'nombre_solicitante': forms.TextInput(attrs={'class': 'form-control'}),
            'email_solicitante': forms.EmailInput(attrs={'class': 'form-control'}),
            'telefono_solicitante': forms.TextInput(attrs={'class': 'form-control'}),
            'motivo': forms.Textarea(attrs={'class': 'form-control', 'rows': 4}),
            'cliente': forms.Select(attrs={'class': 'form-control'}),
        }


# ===============================
#   FORMULARIO DE REGISTRO (ANTIGUO)
# ===============================

class UseRegistrationForm(forms.Form):
    ESTADOS = [('activo', 'ACTIVO'), ('inactivo', 'INACTIVO')]

    nombre = forms.CharField(validators=[
        validators.MinLengthValidator(5),
        validators.MaxLengthValidator(20)
    ])
    fono = forms.CharField(required=False)
    email = forms.CharField()
    password = forms.CharField(widget=forms.PasswordInput())
    estado = forms.CharField(widget=forms.Select(choices=ESTADOS))
    codigo = forms.IntegerField()

    nombre.widget.attrs['class'] = 'form-control'
    fono.widget.attrs['class'] = 'form-control'
    email.widget.attrs['class'] = 'form-control'
    password.widget.attrs['class'] = 'form-control'
    estado.widget.attrs['class'] = 'form-control'
    
    def clean_nombre(self):
        nombre = self.cleaned_data['nombre']
        if len(nombre) < 5:
            raise ValidationError("El nombre debe tener al menos 5 caracteres")
        return nombre

    def clean_email(self):
        email = self.cleaned_data['email']
        if '@' not in email:
            raise ValidationError("Ingrese un email válido")
        return email

    def clean(self):
        cleaned_data = super().clean()
        return cleaned_data