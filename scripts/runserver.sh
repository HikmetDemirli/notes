#!/usr/bin/bash

echo "🚀 Starting development server..."

python manage.py runserver

if [ $? -ne 0 ]; then
echo "❌ Error starting development server"
exit 1
fi

echo "✅ Server running"