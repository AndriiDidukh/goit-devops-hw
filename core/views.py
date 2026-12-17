from django.http import JsonResponse


def home(request):
    return JsonResponse({"status": "ok", "service": "Django + PostgreSQL + Nginx"})

