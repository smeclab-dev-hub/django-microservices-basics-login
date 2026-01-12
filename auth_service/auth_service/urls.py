from django.urls import path
from accounts.views import login_view

urlpatterns = [
    path("api/login/", login_view),
]
