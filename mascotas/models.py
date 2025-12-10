from django.db import models

class Mascota(models.Model):
    ESTADO_CHOICES = [
        ('disponible', 'Disponible'),
        ('reservada', 'Reservada'),
        ('adoptada', 'Adoptada'),
    ]
    
    nombre = models.CharField(max_length=100)
    raza = models.CharField(max_length=100)
    descripcion = models.TextField()
    foto = models.CharField(max_length=150, blank=True, null=True)
    estado = models.CharField(max_length=20, choices=ESTADO_CHOICES, default='disponible')
    adoptado = models.BooleanField(default=False)  # Mantener por compatibilidad

    def __str__(self):
        return f"{self.nombre} - {self.get_estado_display()}"

    class Meta:
        db_table = 'mascota'
        verbose_name = 'mascota'
        verbose_name_plural = 'mascotas'


class Cliente(models.Model):
    Run_Cliente = models.CharField(max_length=10)
    Nombre_Cliente = models.CharField(max_length=50)
    Apellido = models.CharField(max_length=100)
    Correo = models.EmailField()
    Telefono = models.CharField(max_length=12)

    def __str__(self):
        return f"{self.Nombre_Cliente} {self.Apellido}"

    class Meta:
        db_table = 'cliente'


class Solicitud(models.Model):
    Run_cliente = models.ForeignKey('Cliente', on_delete=models.CASCADE)
    id_Mascota = models.ForeignKey('Mascota', on_delete=models.CASCADE)
    Detalle = models.TextField()
    fecha = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"Solicitud de {self.Run_cliente.Nombre_Cliente} por {self.id_Mascota.nombre}"

    class Meta:
        db_table = 'solicitud'


class SolicitudAdopcion(models.Model):
    ESTADO_SOLICITUD = [
        ('pendiente', 'Pendiente'),
        ('aprobada', 'Aprobada'),
        ('rechazada', 'Rechazada'),
    ]
    
    mascota = models.ForeignKey(Mascota, on_delete=models.CASCADE, related_name='solicitudes')
    cliente = models.ForeignKey(Cliente, on_delete=models.CASCADE)
    fecha_solicitud = models.DateTimeField(auto_now_add=True)
    
    nombre_solicitante = models.CharField(max_length=100)
    email_solicitante = models.EmailField()
    telefono_solicitante = models.CharField(max_length=20)
    motivo = models.TextField()
    
    estado = models.CharField(max_length=20, choices=ESTADO_SOLICITUD, default='pendiente')
    fecha_respuesta = models.DateTimeField(null=True, blank=True)
    
    class Meta:
        db_table = 'solicitud_adopcion'
        ordering = ['-fecha_solicitud']
        # Una mascota solo puede tener una solicitud pendiente o aprobada
        constraints = [
            models.UniqueConstraint(
                fields=['mascota'],
                condition=models.Q(estado__in=['pendiente', 'aprobada']),
                name='una_solicitud_activa_por_mascota'
            )
        ]

    def __str__(self):
        return f"Solicitud de {self.nombre_solicitante} por {self.mascota.nombre} - {self.get_estado_display()}"

    def aprobar(self):
        """Aprobar la solicitud y marcar mascota como adoptada"""
        self.estado = 'aprobada'
        self.mascota.estado = 'adoptada'
        self.mascota.adoptado = True
        self.mascota.save()
        from django.utils import timezone
        self.fecha_respuesta = timezone.now()
        self.save()

    def rechazar(self):
        """Rechazar la solicitud y liberar la mascota"""
        self.estado = 'rechazada'
        self.mascota.estado = 'disponible'
        self.mascota.adoptado = False
        self.mascota.save()
        from django.utils import timezone
        self.fecha_respuesta = timezone.now()
        self.save()