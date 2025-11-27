<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <title>Chef Dashboard</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            background: url('https://i.pinimg.com/736x/c0/38/d7/c038d7b772d134069709b52aea769f22.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
        }
        h2 {
            text-align: center;
            margin: 20px 0;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.7);
        }
        .menu-bar {
            background-color: rgba(0, 0, 0, 0.7);
            padding: 10px 0;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
        }
        .menu-bar a {
            text-decoration: none;
            color: #fff;
            font-weight: bold;
            margin: 0 15px;
            padding: 10px 15px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .menu-bar a:hover {
            background-color: #ff6b6b;
        }
        .container {
            width: 80%;
            margin: auto;
            margin-top: 30px;
            padding: 20px;
            background: rgba(0, 0, 0, 0.8);
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.5);
        }
        h3 {
            margin-top: 30px;
            text-align: center;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.7);
        }
        ul {
            list-style-type: none;
            padding: 0;
        }
        ul li {
            background: rgba(255, 255, 255, 0.1);
            margin: 10px 0;
            padding: 10px;
            border-radius: 5px;
            text-align: center;
            color: #fff;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.7);
        }
    </style>
</head>
<body>
    <h2>Welcome, Chef!</h2>
    <div class="menu-bar">
        <a href="addDish.jsp">Add New Dish</a>
        <a href="viewBookings.jsp">View Bookings</a>
        <a href="editProfile.jsp">Edit Profile</a>
        <a href="logout.jsp">Logout</a>
    </div>
    <div class="container">
        <h3>Your Dishes</h3>
        <ul>
            <!-- Example dishes -->
            <li>Grilled Salmon with Lemon Butter</li>
            <li>Classic Margherita Pizza</li>
            <li>Chocolate Lava Cake</li>
            <!-- Replace with dynamic content -->
        </ul>
    </div>
</body>
</html>
