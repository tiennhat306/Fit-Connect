from django.urls import path
from . import views

urlpatterns = [
    path('recommend_plan', views.recommend_plan),
    path('recommend_friend', views.recommend_friend),
    path('health_check', views.health_check),
]
