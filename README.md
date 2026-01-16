# Django Authentication System

A complete Django authentication system with login, signup, password reset, and dashboard.

## Features

- User Registration (Sign Up)
- User Login (with username or email)
- Password Reset (email-based)
- User Dashboard (protected with login_required)
- User Logout
- Modern responsive UI
- Password visibility toggle
- Form validation
- Session management
- Console email backend for development

## Installation

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Run migrations:
```bash
python manage.py migrate
```

3. Create a superuser (optional):
```bash
python manage.py createsuperuser
```

4. Run the development server:
```bash
python manage.py runserver
```

5. Open your browser and navigate to `http://localhost:8000`

## Project Structure

```
auth_system/
├── manage.py
├── requirements.txt
├── auth_system/
│   ├── __init__.py
│   ├── settings.py
│   ├── urls.py
│   ├── asgi.py
│   └── wsgi.py
├── accounts/
│   ├── migrations/
│   ├── __init__.py
│   ├── admin.py
│   ├── apps.py
│   ├── forms.py
│   ├── models.py
│   ├── tests.py
│   ├── urls.py
│   └── views.py
├── templates/
│   ├── base.html
│   ├── login.html
│   ├── signup.html
│   ├── dashboard.html
│   ├── password_reset.html
│   └── password_reset_confirm.html
└── static/
    ├── css/
    │   └── style.css
    └── js/
        └── main.js
```

## URLs

- `/` - Login page
- `/login/` - Login page redirect
- `/signup/` - Registration page
- `/logout/` - Logout
- `/dashboard/` - User dashboard (protected)
- `/password-reset/` - Password reset request
- `/password-reset-confirm/<uid>/<token>/` - Password reset confirmation

## Features Implemented

### Authentication
- Secure login with username or email
- User registration with validation
- Session-based authentication
- Password hashing with Django's built-in auth

### Authorization
- Login required decorator for dashboard
- Redirects unauthenticated users to login

### Forms
- LoginForm - Username/Email and Password
- SignUpForm - Registration with email validation
- PasswordResetForm - Email verification
- PasswordResetConfirmForm - New password entry

### UI/UX
- Modern gradient background
- Centered authentication cards
- Responsive design for mobile
- Password visibility toggle (eye icon)
- Color-coded messages (green for success, red for errors)
- Auto-hiding alerts
- Professional styling

### Email
- Console email backend for development
- Password reset emails with token links
- 24-hour token expiration

## Database

Uses SQLite3 (default Django database)

## Security Features

- CSRF protection on all forms
- Password hashing
- Session management
- Token-based password reset
- Email verification for password reset
