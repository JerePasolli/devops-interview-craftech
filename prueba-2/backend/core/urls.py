from django.http import HttpResponse
from django.urls import path, include

urlpatterns = [
    path("api/health", lambda request: HttpResponse("ok")),
    path("api/users/", include(("api.routers", "api"), namespace="api")),
]
