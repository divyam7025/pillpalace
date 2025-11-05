from django.contrib import admin
from django.urls import path
from . import views

urlpatterns = [
    
    path("",views.index,name="index"),
    path("admin_index/",views.admin_index,name="admin_index"),
    path("register/",views.register,name="register"),
    path("log/",views.log,name="log"),
    path("supplier/",views.supplier,name="supplier"),
    path("contact/",views.contact,name="contact"),
    path("about/",views.about,name="about"),
    path("user_action/",views.user_action,name='user_action'),
    path("supplier_action/",views.supplier_action,name='supplier_action'),
    path("logout_view/",views.logout_view,name='logout_view'),
    path("login_action/",views.login_action,name='login_action'),
    path("supplier_home/",views.supplier_home,name='supplier_home'),
    path("user_home/",views.user_home,name='user_home'),
    path("admin_home/",views.admin_home,name='admin_home'),
    path("category/",views.category,name="category"),
    path("medicinedetails/",views.medicinedetails,name="medicinedetails"),
    path("delete/",views.delete,name="delete"),
    path("medicine_list/",views.medicine_list,name="medicine_list"),
    path("supplier_list/",views.supplier_list,name="supplier_list"),
    path("sdelete/",views.sdelete,name="sdelete"),
    path("request/",views.request,name="request"),
    path("view_request/",views.view_request,name="view_request"),
    path('request/accept/<int:request_id>/', views.accept_request, name='accept_request'),
    path('request/reject/<int:request_id>/', views.reject_request, name='reject_request'),
    path("request_status/",views.request_status,name="request_status"),
    path('accepted-requests/', views.request_status, name='request_status'),
    path('umedicine_details/',views.umedicine_details,name='umedicine_details'),
    path('purchase/',views.purchase,name='purchase'),
    path('feedback/',views.feedback,name='feedback'),
    path('reply_feedback/',views.reply_feedback,name='reply_feedback'),
    path('bookings/',views.bookings,name='bookings'),
    path('profile/',views.profile,name='profile'),
    path('s_profile/',views.s_profile,name='s_profile'),
    path('Purchase_history/',views.Purchase_history,name='Purchase_history'),
    path('update_status/',views.update_status,name='update_status')
    
    
    
        


]

