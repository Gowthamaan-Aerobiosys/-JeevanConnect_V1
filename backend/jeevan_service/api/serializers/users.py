from rest_framework import serializers
from django.contrib.auth.password_validation import validate_password
from api.models.users import Users

class UserSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True, required=True)

    class Meta:
        model = Users
        fields = ('id', 'email', 'first_name', 'last_name', 'registration_number', 'password')
        read_only_fields = ('id',)

    def validate_password(self, value):
        try:
            validate_password(value)
        except serializers.ValidationError as e:
            raise serializers.ValidationError(str(e))
        return value

    def create(self, validated_data):
        user = Users.create_user(**validated_data)
        return user

class SigninSerializer(serializers.Serializer):
    email = serializers.EmailField()
    password = serializers.CharField()