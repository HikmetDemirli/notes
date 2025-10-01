from django.contrib import models
from mongoengine import Document, StringField, DateTimeField
from datetime import datetime


class Note(models.Model):
    title = models.CharField(max_length=200, required=True)
    content = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)
    
    def __str__(self):
        return self.title

class Note(Document):
    title = StringField(max_length=200, required=True)
    content = StringField()
    created_at = DateTimeField(default=datetime.now)
    
    def __str__(self):
        return self.title   