from rest_framework import serializers
from .models import SolicitudAdopcion

class SolicitudSerializer(serializers.ModelSerializer):
    mascota_nombre = serializers.CharField(source='mascota.nombre', read_only=True)
    mascota_raza = serializers.CharField(source='mascota.raza', read_only=True)
    
    class Meta:
        model = SolicitudAdopcion
        fields = [
            'id',
            'mascota',
            'mascota_nombre',
            'mascota_raza',
            'nombre_solicitante',
            'email_solicitante',
            'telefono_solicitante',
            'fecha_solicitud',
            'motivo'
        ]
        read_only_fields = ['fecha_solicitud']