<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register as Chef</title>
</head>
<body>
    <div class="container">
        <h1>Register Chef</h1>
        <form action="ADD_NewChef" method="post">
        
            <div class="input-container">
                <label for="chid">Enter ID:</label>
                <input type="number" id="chid" name="chid" required>
            </div>
            <div class="input-container">
                <label for="chname">Enter Name:</label>
                <input type="text" id="chname" name="chname" required>
            </div>
            <div class="input-container">
                <label for="chspecialty">Enter Specialty:</label>
                <input type="text" id="chspecialty" name="chspecialty" required>
            </div>
            <div class="input-container">
                <label for="chopenTime">Enter Open Time:</label>
                <input type="time" id="chopenTime" name="chopenTime" required>
            </div>
            <div class="input-container">
                <label for="chcloseTime">Enter Close Time:</label>
                <input type="time" id="chcloseTime" name="chcloseTime" required>
            </div>
            <div class="input-container">
                <label for="chaddress">Enter Address:</label>
                <input type="text" id="chaddress" name="chaddress" required>
            </div>
            <div class="input-container">
                <label for="charea">Enter Area:</label>
                <input type="text" id="charea" name="charea" required>
            </div>
            <div class="input-container">
                <label for="chcity">Enter City:</label>
                <input type="text" id="chcity" name="chcity" required>
            </div>
            <div class="input-container">
                <label for="chpincode">Enter Pincode:</label>
                <input type="number" id="chpincode" name="chpincode" required>
            </div>
            <div class="input-container">
                <label for="chcontact">Enter Contact:</label>
                <input type="tel" id="chcontact" name="chcontact" required>
            </div>
            <div class="input-container">
                <label for="chemail">Enter Email:</label>
                <input type="email" id="chemail" name="chemail" required>
            </div>
            <div class="input-container">
                <label for="chpassword">Enter Password:</label>
                <input type="password" id="chpassword" name="chpassword" required>
            </div>
            <input type="submit" value="Register">
        </form>
    </div>
</body>
</html>
