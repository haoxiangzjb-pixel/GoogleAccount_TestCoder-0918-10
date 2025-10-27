from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    # Context data to pass to the template
    context = {
        'title': 'My Django Page',
        'message': 'Welcome to my Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)

# Alternative view with a different template
def another_template_view(request):
    """
    Another example of a Django view that renders a template
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is the content of another page.',
        'user_data': {'name': 'John', 'email': 'john@example.com'}
    }
    
    return render(request, 'another_template.html', context)