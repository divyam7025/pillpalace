from django.shortcuts import render,HttpResponse,redirect,get_object_or_404
from .models import *
from django.db.models import Q
from django.contrib import messages
from django.contrib.auth import authenticate
from datetime import date,datetime,timedelta
from django.contrib.auth import logout
from django.utils.timezone import now
from django.utils import timezone

# Create your views here.
def index(request):
    return render(request,'index.html')  


def admin_index(request):
    return render(request,'master/index.html')


def register(request):
    return render(request,'register.html')


def log(request):
    return render(request,'login.html')


def supplier(request):
    if request.method == "POST":
        obj = SupplierRegister()
        obj.Name = request.POST['name']
        obj.phone_number = request.POST['phone']
        obj.Email = request.POST['email']
        obj.Address = request.POST['address']
    return render(request,'master/supregister.html')

def supplier_list(request):
    data=SupplierRegister.objects.all()
    return render(request,'master/supplier_list.html',{'data':data})

def sdelete(request):
    obj = SupplierRegister.objects.get(supplier_id=request.GET.get('supplier_id'))
    obj.delete()
    return redirect('supplier_list')   

def contact(request):
    return render(request,'contact.html')

def about(request):
    return render(request,'about.html')




def category(request):
    if request.method == "POST":
        obj = Category()
        obj.category = request.POST['Category']
        obj.description = request.POST['description']
        obj.save()
        messages.add_message(request, messages.INFO, 'Category added successfully.')
        return redirect('category')  
    
    if request.method == "GET" and request.GET.get('category_id'):
        category_id = request.GET.get('category_id')
        try:
            obj = Category.objects.get(category_id=category_id)
            obj.delete()
            messages.add_message(request, messages.INFO, 'Category deleted successfully.')
        except Category.DoesNotExist:
            messages.add_message(request, messages.ERROR, 'Category not found.')

    categories = Category.objects.all()
    return render(request, 'master/category.html', {'categories': categories})




def request(request):
    if request.method == "POST":
        obj = Request()
        obj.quantity = request.POST['quantity']
        obj.discription = request.POST['description']
        medicine_id = request.POST['medicine']
        supplier_id = request.POST['supplier']
        obj.medicine = MedicineDetails.objects.get(medicine_id=medicine_id)  
        obj.supplier = SupplierRegister.objects.get(supplier_id=supplier_id) 
        obj.save()
        return redirect('request')
    
    medicines = MedicineDetails.objects.all()
    supplier=SupplierRegister.objects.all()
    return render(request, 'master/request.html', {'medicines': medicines,'supplier':supplier})





def medicinedetails(request):
    if request.method == "POST":
        name = request.POST['Name']
        description = request.POST['Description']
        price = request.POST['Price']
        available_quantity = request.POST['available_quantity']
        category = request.POST['Category']

        if MedicineDetails.objects.filter(name=name).exists():
            messages.add_message(request, messages.ERROR, 'Medicine with this name already exists.')
            return redirect('medicinedetails')

        obj = MedicineDetails()
        obj.name = name
        obj.description = description
        obj.price = price
        obj.available_quantity = available_quantity
        
        if category:
            try:
                obj.category = Category.objects.get(category_id=category)
            except Category.DoesNotExist:
                messages.add_message(request, messages.ERROR, 'Invalid category selected.')
                return redirect('medicinedetails')

        if 'image' in request.FILES:
            obj.image = request.FILES['image']

        obj.save()
        messages.add_message(request, messages.INFO, 'Medicine added successfully.')
        return redirect('medicinedetails') 
    categories = Category.objects.all()
    return render(request, 'master/medicinedetails.html', {'categories': categories})


 
def medicine_list(request):
    data=MedicineDetails.objects.all()
    return render(request,'master/medicine_list.html',{'data':data})



def delete(request):
    obj = MedicineDetails.objects.get(medicine_id=request.GET.get('medicine_id'))
    obj.delete()
    return redirect('medicine_list')



def login_action(request):
    if request.method == 'POST':
        u = request.POST.get("username")
        p = request.POST.get("password")
        
        obj = authenticate(username=u, password=p)
        
        if obj is not None:
            if obj.is_superuser:
                request.session['aname'] = u
                request.session['slogid'] = obj.id
                return redirect('admin_home') 
            else:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log')  # Redirect to login page

        else:
            try:
                obj1 = Login.objects.get(username=u, password=p)

                if obj1.Usertype == "User":
                    request.session['uname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('user_home') 

                elif obj1.Usertype == "Supplier":
                    request.session['sname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('supplier_home') 

                else:
                    messages.add_message(request, messages.INFO, 'Invalid User.')
                    return redirect('log') 
            except Login.DoesNotExist:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log') 

    return render(request, 'login.html')




def user_action(request):
   
    username=request.POST.get("username")
    data = {
       'username_exists': Login.objects.filter(username=username).exists(),
        'error':"Username Already Exist"
    }
    if(data["username_exists"]==False):
        tbl1=Login()
        username=request.POST.get("username")
        tbl1.username=request.POST.get("username")
        password=request.POST.get("password")
        tbl1.password=password
        tbl1.Usertype="User"
        tbl1.status="Approved"
        tbl1.save()
        obj=Login.objects.get(username=username,password=password)

        u=UserRegister()

        u.login_id = obj.login_id
        u.Name=request.POST.get("Name")
        u.phone_number =request.POST.get("phone")
        u.Email=request.POST.get("Email")
        u.Address=request.POST.get("Address")
        u.save()
        messages.add_message(request, messages.INFO, 'Registered successfully.')
        return redirect('register')
    else:
        messages.add_message(request, messages.INFO, 'User name is already Exist. Sorry Registration Failed.')
        return redirect('register')
    




def supplier_action(request):
    if request.method == 'POST':
        username = request.POST.get("username")
        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }
        
        if not data["username_exists"]:
            password = request.POST.get("password")
            
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password 
            tbl1.Usertype = "Supplier"
            tbl1.save()
            
            obj = Login.objects.get(username=username)
            
            w = SupplierRegister()
            w.login = obj
            w.Name = request.POST.get("name")
            w.phone_number = request.POST.get("phone")
            w.Email = request.POST.get("email")
            w.Address = request.POST.get("address")
            w.save()
            
            messages.add_message(request, messages.INFO, 'Supplier registered successfully.')
            return redirect('supplier_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('supplier_action')
    return render(request, 'master/supregister.html')

def logout_view(request):
    logout(request)  
    request.session.delete()
    return redirect('log') 


def admin_home(request):
    if 'aname' in request.session:
     return render(request,'Master/index.html')
    else:
      return redirect('log')
    
def supplier_home(request):
    if 'sname' in request.session:
     data=SupplierRegister.objects.get(login_id= request.session['slogid'])
     request.session['supplier_id']=data.supplier_id
     return render(request,'supplier/index.html')
    else:
      return redirect('log')
    
     
def user_home(request):
    if 'uname' in request.session:
     data=UserRegister.objects.get(login_id= request.session['slogid'])
     request.session['user_id']=data.user_id
     return render(request,'User/index.html')
    else:
      return redirect('log')
    
def view_request(request):
    supplier= SupplierRegister.objects.get(login_id=request.session['slogid'])
    requests = Request.objects.filter(status='pending',supplier=supplier)
    return render(request, 'supplier/view_request.html', {'requests': requests})


def Purchase_history(request):
    user= UserRegister.objects.get(login_id=request.session['slogid'])
    history = MedicinePurchase.objects.filter(user=user)
    return render(request, 'user/Purchase_history.html', {'history': history})

def profile(request):
    if 'uname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = UserRegister.objects.get(user_id=request.POST.get("user"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('profile')
        except UserRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('profile')

    data = UserRegister.objects.get(user_id=request.session['user_id'])
    return render(request,'user/user_profile.html', {"data": data})
   
from django.shortcuts import render, redirect
from django.contrib import messages
from .models import SupplierRegister

def s_profile(request):
    # Check if supplier is logged in by verifying the session
    if 'supplier_id' not in request.session:
        return redirect('log')  # Redirect to login page if not logged in

    # Handle the form submission for profile update
    if request.method == 'POST':
        try:
            # Get the supplier object using the supplier_id from the session
            obj = SupplierRegister.objects.get(supplier_id=request.POST.get("supplier"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()  # Save the updated supplier details to the database

            # Display success message after successful update
            messages.success(request, 'Profile updated successfully.')
            return redirect('s_profile')  # Redirect to the same profile page after update
        except SupplierRegister.DoesNotExist:
            # Display error message if the supplier doesn't exist
            messages.error(request, 'Supplier not found.')
            return redirect('s_profile')  # Redirect back to profile page on error

    # Get the supplier data from the database using the supplier_id stored in the session
    data = SupplierRegister.objects.get(supplier_id=request.session['supplier_id'])
    return render(request, 'supplier/s_profile.html', {"data": data})  # Render the profile template with the supplier data

   

def accept_request(request, request_id):
    if request.method == "POST":
        quantity = int(request.POST['quantity'])  
        try:
            req = Request.objects.get(request_id=request_id)
            req.status = 'Accepted'  
            req.save()
            
            medicine = req.medicine  
            medicine_details = MedicineDetails.objects.get(medicine_id=medicine.medicine_id)  
            
            medicine_details.available_quantity += quantity
            medicine_details.save() 
            messages.add_message(request, messages.INFO, 'Accepted Successfully.') # Save the updated MedicineDetails object

        except Request.DoesNotExist:
            pass
        except MedicineDetails.DoesNotExist:
            pass
        
        return redirect('view_request')


def reject_request(request, request_id):
    if request.method == "POST":
        try:
            req = Request.objects.get(request_id=request_id)
            req.status = 'Rejected'  # Set the status to 'Rejected'
            req.save()
        except Request.DoesNotExist:
           
            pass
        return redirect('view_request')  
    


def request_status(request):
    requests = Request.objects.all()
    data=MedicineDetails.objects.all()
    return render(request, 'master/request_status.html', {'requests': requests,'data':data})


from django.core.paginator import Paginator
from .models import MedicineDetails, Category

def umedicine_details(request):
    categories = Category.objects.all()

    search_query = request.GET.get('q', '')
    
    medicines = MedicineDetails.objects.all()
    if search_query:
        medicines = medicines.filter(name__icontains=search_query)

    paginator = Paginator(medicines, 6)  # Show 6 medicines per page
    page_number = request.GET.get('page')
    data = paginator.get_page(page_number)

    return render(request, 'user/umedicine_details.html', {
        'data': data,
        'categories': categories,
        'search_query': search_query,
    })







def feedback(request):
    if 'uname' not in request.session:
        return redirect('user_login') 
    try:
        user = UserRegister.objects.get(login_id=request.session['slogid'])
    except UserRegister.DoesNotExist:
        messages.error(request, "User not found.")
        return redirect('user_login')

    if request.method == 'POST':
        feedback_text = request.POST.get("feedback")
        if feedback_text:
            Feedback.objects.create(
                feedback=feedback_text,
                date=now(),
                user=user
            )
            messages.success(request, 'Feedback submitted successfully!')
            return redirect('feedback')  # Redirect to avoid re-submission on refresh
        else:
            messages.error(request, 'Feedback cannot be empty!')

    data = Feedback.objects.filter(user=user).order_by('-date') 
    return render(request, 'user/user_feedback.html', {'data': data})


def reply_feedback(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            fd_id = request.POST.get('fd_id')
            reply = request.POST.get('reply')
            
            Feedback.objects.filter(fd_id=fd_id).update(reply=reply)
            messages.success(request, 'Reply submitted successfully.')
            return redirect('reply_feedback') 
            
        else:
            data = Feedback.objects.all() 
            return render(request, 'master/feedback_views.html', {'data': data})
    else:
        return redirect('user_home')
    




from decimal import Decimal

def purchase(request):
    medicine = get_object_or_404(MedicineDetails, medicine_id=request.GET.get('medicine_id'))
    
    user = get_object_or_404(UserRegister, user_id=request.session['user_id'])
    
    if request.method == 'POST':
        quantity = int(request.POST.get('quantity'))
        card_number = request.POST.get('card_number')
        expiry_date = request.POST.get('expiry_date')
        cvv = request.POST.get('cvv')
        
        if quantity > medicine.available_quantity:
            messages.error(request, "Not enough stock available.")
            return render(request, 'user/medicine_purchase.html', {"medicine": medicine})
        
        total_price = Decimal(medicine.price) * quantity

        purchase = MedicinePurchase.objects.create(
            medicine=medicine,
            user=user,
            quantity=quantity,
            total_price=total_price,
            card_number=card_number,
            expiry_date=expiry_date,
            cvv=cvv,
            date=now(),
            status='pending'
        )
        
        medicine.available_quantity -= quantity
        medicine.save()

        # Show success message
        messages.success(request, f"Purchase successful! You bought {quantity} {medicine.name}(s).")
        
        return redirect('umedicine_details')  # You should define a URL named 'purchase_success'

    return render(request, 'user/medicine_purchase.html', {"medicine": medicine})


def bookings(request):
    if 'aname' not in request.session:
        return redirect('log') 
    bookings=MedicinePurchase.objects.all()
    return render(request, 'master/bookings.html', {"bookings": bookings})








def update_status(request):
    if 'aname' not in request.session:
        return redirect('/log/')
    
    if request.method == 'POST':
        purchase_id = request.POST.get('purchase_id')
        status = request.POST.get('status')

        if purchase_id and status:
            purchase = MedicinePurchase.objects.get(purchase_id=request.POST.get('purchase_id'))
            purchase.status = status 
            # Set the delivered_date if status is "Delivered"
            if status == 'Delivered':
                purchase.date = timezone.now().date()
            else:
                purchase.date = None  

            purchase.save()

            messages.success(request, 'Status updated successfully.')
            return redirect('/bookings/') 
        else:
            messages.error(request, 'Please select a status.')

    