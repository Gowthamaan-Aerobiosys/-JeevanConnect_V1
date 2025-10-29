from rest_framework import status
from rest_framework.decorators import api_view, permission_classes
from rest_framework.response import Response
from rest_framework.permissions import AllowAny
from rest_framework_simplejwt.tokens import RefreshToken
from rest_framework_simplejwt.exceptions import TokenError
from rest_framework_simplejwt.authentication import JWTAuthentication
from rest_framework.permissions import IsAuthenticated
from api.utils import create_response
from api.serializers.users import SigninSerializer, UserSerializer
from api.models.users import Users
from django.contrib.auth.hashers import check_password
from django.contrib.sites.shortcuts import get_current_site
from django.template.loader import get_template
import random

from shared.mailer import jc_mailer

@api_view(['POST'])
def signup(request):
    try:
        serializer = UserSerializer(data=request.data)
        if serializer.is_valid():
            user = serializer.save()
            response_data = {
                'user': {
                    'id': str(user.id),  
                    'email': user.email,
                    'first_name': user.first_name,
                    'last_name': user.last_name,
                    'registration_number': user.registration_number
                },
            }
            return Response(
                create_response(
                    status=True,
                    data=response_data,
                    message="User registered successfully"
                ),
                status=status.HTTP_201_CREATED
            )
        return Response(
            create_response(
                status=False,
                message=serializer.errors
            ),
            status=status.HTTP_400_BAD_REQUEST
        )
        
    except Exception as e:
        print(e)
        return Response(
            create_response(
                status=False,
                message="Signup Failed!"
            ),
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )
    
@api_view(['POST'])
def signin(request):
    try:
        serializer = SigninSerializer(data=request.data)
        if not serializer.is_valid():
            return Response(
                create_response(
                    status=False,
                    message=serializer.errors
                ),
                status=status.HTTP_400_BAD_REQUEST
            )

        email = serializer.validated_data['email']
        password = serializer.validated_data['password']

        try:
            user = Users.objects.get(email=email)
        except Users.DoesNotExist:
            return Response(
                create_response(
                    status=False,
                    message="Invalid email or password"
                ),
                status=status.HTTP_401_UNAUTHORIZED
            )
            
        # Verify password
        if not check_password(password, user.password):
            return Response(
                create_response(
                    status=False,
                    message="Invalid email or password"
                ),
                status=status.HTTP_401_UNAUTHORIZED
            )

        # Check if user is active
        if not user.status:
            return Response(
                create_response(
                    status=False,
                    message="Account is deactivated. Please contact support."
                ),
                status=status.HTTP_401_UNAUTHORIZED
            )

        # Generate tokens
        refresh = RefreshToken.for_user(user)
        
        response_data = {
            'user': {
                'id': str(user.id),
                'email': user.email,
                'first_name': user.first_name,
                'last_name': user.last_name,
                'registration_number': user.registration_number
            },
            'tokens': str(refresh.access_token),
        }

        return Response(
            create_response(
                status=True,
                data=response_data,
                message="Login successful"
            ),
            status=status.HTTP_200_OK
        )

    except Exception as e:
        print(e)
        return Response(
            create_response(
                status=False,
                message="Login failed! Please try again."
            ),
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )
    
@api_view(['GET'])

def iam(request):
    """
    Endpoint to verify token validity and get current user info.
    If this endpoint returns 401, frontend should redirect to login and delete details
    """
    try:
        auth_header = request.headers.get('Authorization')
        if not auth_header:   
            return Response(
                create_response(
                    status=True,
                    data={},
                    message="Token is invalid"
                ),
                status=status.HTTP_401_UNAUTHORIZED
            )
        jwt_authenticator = JWTAuthentication()
        validated_token = jwt_authenticator.get_validated_token(auth_header)
        return Response(
            create_response(
                status=True,
                data={},
                message="Token is valid"
            ),
            status=status.HTTP_200_OK
        )

    except Exception as e:
        print(e)
        return Response(
            create_response(
                status=False,
                message="Failed to get user information"
            ),
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )

@api_view(['POST'])
def email_verification(request):
    try:
        serializer = UserSerializer(data=request.data, many=False)
        if serializer.is_valid():
            user = serializer.data
            otp = random.randint(100000, 999999)
            return auth_mailer(mail_type=1, request=request, kwargs={"user":user, "otp": otp})

        return Response(
            create_response(
                status=False,
                message=serializer.errors
            ),
            status=status.HTTP_400_BAD_REQUEST
        )
        
    except Exception as e:
        print(e)
        return Response(
            create_response(
                status=False,
                message="Signup Failed!"
            ),
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )

        
def auth_mailer(mail_type, request, **kwargs):
    current_site = get_current_site(request)
    try:
        if mail_type==1:
            subject = 'Account confirmation - JeevanConnect'
            user = kwargs['kwargs']['user']
            context = {
                'user': user["first_name"]+" "+user["last_name"],
                'domain': current_site.domain,
                'otp': kwargs['kwargs']['otp']
            }
            message = get_template('mail/authentication/account_confirmation.html').render(context)
            jc_mailer.send_email(to=[user["email"]], subject=subject, message=message, content_type='html')
            return Response(
                create_response(
                    status=True,
                    data= {
                        'otp': kwargs['kwargs']['otp']
                    },
                    message="Email Verification OTP Sent"
                ),
                status=status.HTTP_200_OK
            )
        
        else:
            return Response(
            create_response(
                status=False,
                message="Auth Mailer ID not implemented"
            ),
            status=status.HTTP_501_NOT_IMPLEMENTED
        )
    except Exception as exception:
        print(exception)
        return Response(
            create_response(
                status=False,
                message="Mailer fault"
            ),
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )