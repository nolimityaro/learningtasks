from django.shortcuts import render

# Create your views here.

from django.shortcuts import render

def home(request):
    context = {'name': 'Yusuf'}
    return render(request, 'myapp/home.html', context)
