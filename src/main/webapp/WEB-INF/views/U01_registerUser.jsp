<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register as User</title>
</head>
<body>
    <div class="container">
        <h1>Register User</h1>
        <form action="ADD_NewUser" method="post">
        	<div class="input-container">
                <label for="id">Enter Id</label>
                <input type="text" id="name" name="Uid" required>
            </div>
            <div class="input-container">
                <label for="name">Enter Name:</label>
                <input type="text" id="name" name="Uname" required>
            </div>
            <div class="input-container">
                <label for="city">Enter City:</label>
                <input type="text" id="city" name="Ucity" required>
            </div>
            <div class="input-container">
                <label for="contact">Enter Contact:</label>
                <input type="text" id="contact" name="Ucontact" required>
            </div>
            <div class="input-container">
                <label for="address">Enter Address:</label>
                <input type="text" id="address" name="Uaddress" required>
            </div>
            <div class="input-container">
                <label for="pincode">Enter Pincode:</label>
                <input type="text" id="pincode" name="Upincode" required>
            </div>
            <div class="input-container">
                <label for="email">Enter Email:</label>
                <input type="email" id="email" name="Uemail" required>
            </div>
            <div class="input-container">
                <label for="password">Enter Password:</label>
                <input type="password" id="password" name="Upassword" required>
            </div>
            <input type="submit" value="Register">
        </form>
    </div>
</body>

</html>
