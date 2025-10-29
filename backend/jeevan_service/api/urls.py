from django.urls import path
from api.views import users

urlpatterns = [
    path('auth/signup/', users.signup, name='signup'),
    path('auth/signin/', users.signin, name='signin'),
    path('auth/iam/', users.iam, name='iam'),
    path('auth/verify_email/', users.email_verification, name='verify_email'),
]