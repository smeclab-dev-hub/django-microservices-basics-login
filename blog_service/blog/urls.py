from django.urls import path
from .views import list_blogs, create_blog, delete_blog

urlpatterns = [
    path("blogs/", list_blogs),
    path("blogs/create/", create_blog),
    path("blogs/delete/<int:blog_id>/", delete_blog),
]
