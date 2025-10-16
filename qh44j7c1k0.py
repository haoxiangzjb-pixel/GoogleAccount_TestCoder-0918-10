from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    # Sample context data to pass to the template
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view with basic HttpResponse
def hello_view(request):
    """
    A simple Django view that returns an HttpResponse.
    """
    return HttpResponse("Hello, Django!")