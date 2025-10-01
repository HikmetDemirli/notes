from .base import *
import mongoengine
import os

DEBUG = False
ALLOWED_HOSTS = []  # Bunu kendi domaininle değiştir

# MongoDB bağlantısı
mongoengine.connect(
    db=os.getenv('MONGODB_NAME'),
    host=os.getenv('MONGODB_HOST'),
    port=int(os.getenv('MONGODB_PORT', 27017)),
    username=os.getenv('MONGODB_USERNAME'),
    password=os.getenv('MONGODB_PASSWORD'),
    authentication_source='admin',
)

DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.dummy',
    }
}

INSTALLED_APPS += [
    # admin, auth, sessions kaldırıldı çünkü SQL kullanılmıyor
]
