from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


# Alternative view with additional functionality
def another_view(request):
    """
    Another example of a Django view that renders a template
    """
    # You can process data here
    import datetime
    current_time = datetime.datetime.now()
    
    context = {
        'page_title': 'Dynamic Page',
        'current_time': current_time,
        'user': request.user if hasattr(request, 'user') else None
    }
    
    return render(request, 'another_template.html', context)