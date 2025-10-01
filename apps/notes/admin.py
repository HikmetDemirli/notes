from django.contrib import admin
from .models import Note

# Register your models here.
admin.site.site_header = "Notes Admin"
admin.site.site_title = "Notes Admin Portal"
admin.site.index_title = "Welcome to the Notes Admin Portal"

admin.site.register(Note)