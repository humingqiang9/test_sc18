from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A Django view that renders a home template
    """
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django application!',
        'features': [
            'User authentication',
            'Data management',
            'Responsive design'
        ]
    }
    
    # Render the home template with context
    return render(request, 'home.html', context)

def about_view(request):
    """
    A Django view that renders an about template
    """
    context = {
        'title': 'About Us',
        'company_name': 'My Company',
        'description': 'We build amazing web applications with Django'
    }
    
    return render(request, 'about.html', context)