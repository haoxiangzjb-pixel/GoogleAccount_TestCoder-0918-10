from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example of a Django view that renders a template.
    """
    context = {
        'page_title': 'My Django Page',
        'content': 'This is content from the view context.'
    }
    
    return render(request, 'another_template.html', context)