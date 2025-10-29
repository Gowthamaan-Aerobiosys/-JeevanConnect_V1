from django.db import models
from django.utils import timezone
import uuid
from django.contrib.auth.hashers import make_password

class Users(models.Model):
    GENDER_CHOICES = [
        ('M', 'Male'),
        ('F', 'Female'),
        ('O', 'Other'),
    ]

    id = models.UUIDField(
        primary_key=True,
        default=uuid.uuid4,
        editable=False,
        db_index=True  # Add index for better performance
    )
    first_name = models.CharField(max_length=255)
    last_name = models.CharField(max_length=255)
    registration_number = models.CharField(
        max_length=255,
        unique=True
    )
    gender = models.CharField(
        max_length=1,
        choices=GENDER_CHOICES,
        blank=True,
        null=True
    )
    age = models.PositiveIntegerField(blank=True, null=True)
    email = models.EmailField(unique=True)
    password = models.CharField(max_length=255)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    status = models.BooleanField(default=True)
    
    class Meta:
        db_table = 'users'
        verbose_name = "Users"
        verbose_name_plural = "Users"
    
    def get_full_name(self):
        return self.first_name+" "+self.last_name

    def __str__(self):
        return f"{self.first_name} {self.last_name}"

    def save(self, *args, **kwargs):
        if not self.created_at:
            self.created_at = timezone.now()
        
        if self._state.adding or (
            self.password and not self.password.startswith(('pbkdf2_sha256$', 'bcrypt$', 'argon2'))):
            self.password = make_password(self.password)

        self.updated_at = timezone.now()
        super().save(*args, **kwargs)
    
    @property
    def is_active(self):
        return self.status

    @classmethod
    def create_user(cls, **validated_data):
        return cls.objects.create(**validated_data)