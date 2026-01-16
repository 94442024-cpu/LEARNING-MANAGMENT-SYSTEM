#!/bin/bash
# Django Authentication System - Run Script

echo "Installing dependencies..."
pip install Django==4.2.7

echo ""
echo "Running migrations..."
python manage.py migrate

echo ""
echo "Starting server..."
python manage.py runserver
