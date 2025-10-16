from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view example with more functionality
def another_view(request):
    """
    Another example view with more functionality.
    """
    # You can add logic here to process data
    import datetime
    current_time = datetime.datetime.now()
    
    context = {
        'current_time': current_time,
        'page_title': 'Dynamic Page'
    }
    
    return render(request, 'dynamic_template.html', context)