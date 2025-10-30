from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template with context data
    """
    context = {
        'title': 'Welcome to My Site',
        'welcome_message': 'This is a Django view rendering a template!',
        'features': [
            'Easy template rendering',
            'Context processing',
            'Request handling'
        ]
    }
    # Renders the template 'my_template.html' with the provided context
    return render(request, 'my_template.html', context)

def about_view(request):
    """
    Another example of a Django view that renders a template
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'Learn more about our Django application'
    }
    return render(request, 'about.html', context)