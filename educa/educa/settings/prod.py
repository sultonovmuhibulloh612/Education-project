from .base import *
import os

DEBUG = True
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.environ.get('POSTGRES_DB'),
        'USER': os.environ.get('POSTGRES_USER'),
        'PASSWORD': os.environ.get('POSTGRES_PASSWORD'),
        'HOST': 'db',
        'PORT': 5432,
    }
}

REDIS_PASSWORD = os.environ.get('REDIS_PASSWORD')
REDIS_URL = f"redis://:{REDIS_PASSWORD}@cache:6379"

CACHES = {
    "default": {
        "BACKEND": "django.core.cache.backends.redis.RedisCache",
        "LOCATION": REDIS_URL,
    }
}

CHANNEL_LAYERS['default']['CONFIG']['hosts'] = [REDIS_URL]
ALLOWED_HOSTS = ['educaproject.com', 'www.educaproject.com']
CSRF_COOKIE_SECURE = True
SESSION_COOKIE_SECURE = True
SECURE_SSL_REDIRECT = True
SECRET_KEY = os.environ.get('DJANGO_SECRET_KEY')