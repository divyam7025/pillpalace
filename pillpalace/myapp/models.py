from django.db import models

# Create your models here.



#USER LOGIN
class Login(models.Model):
    login_id=models.AutoField(primary_key=True)
    username=models.CharField(max_length=50)
    password=models.TextField()
    Usertype=models.CharField(max_length=50)

#USER REGISTRATION
    
class UserRegister(models.Model):
    user_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()

#EMPLOYEE REGISTRATION
class SupplierRegister(models.Model):
    supplier_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()

class Category(models.Model):
    category_id=models.AutoField(primary_key=True) 
    category= models.CharField(max_length=50)
    description = models.TextField(null=True, blank=True) 

#MEDICINE details
class MedicineDetails(models.Model):
    medicine_id = models.AutoField(primary_key=True)
    category = models.ForeignKey(Category, on_delete=models.CASCADE)
    name = models.CharField(max_length=50)
    description = models.TextField(null=True, blank=True)
    price = models.DecimalField(max_digits=10, decimal_places=2)
    image = models.ImageField(upload_to='medicine_images/', null=True, blank=True)

    available_quantity=models.PositiveIntegerField()




#medicine sale
class MedicinePurchase(models.Model):
    purchase_id = models.AutoField(primary_key=True)
    medicine = models.ForeignKey(MedicineDetails, on_delete=models.CASCADE)
    user=models.ForeignKey(UserRegister,on_delete=models.CASCADE)
    quantity= models.PositiveIntegerField()
    total_price = models.DecimalField(max_digits=10, decimal_places=2)
    date = models.DateTimeField(auto_now_add=True)
    card_number = models.CharField(max_length=16, null=True, blank=True)  
    expiry_date = models.CharField(max_length=5, null=True, blank=True)
    cvv = models.CharField(max_length=3, null=True, blank=True) 
    status = models.CharField(max_length=50,null=True)





#feedback
class Feedback(models.Model):
    fd_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(UserRegister, on_delete=models.CASCADE,null=True)
    date = models.DateTimeField(auto_now_add=True)
    feedback = models.TextField(null=True)
    reply = models.TextField(null=True, blank=True)

    class Meta:
        db_table = 'tbl_feedback'

#request
class Request(models.Model):
    request_id=models.AutoField(primary_key=True)
    supplier=models.ForeignKey(SupplierRegister, on_delete=models.CASCADE,null=True)
    medicine = models.ForeignKey(MedicineDetails, on_delete=models.CASCADE)
    quantity=models.PositiveBigIntegerField()
    discription=models.TextField(null=True, blank=True)
    status = models.CharField(
        max_length=10,  
        default='pending'
    )


