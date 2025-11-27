<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chef Booking - Admin Login</title>
    <style>
        /* General styling for the page */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url('https://i.pinimg.com/736x/1f/2e/d7/1f2ed796410477e1a734a08a516a7c9e.jpg'); /* Replace with actual image link or path */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #fff;
        }

        /* Styling for the login container */
        .login-container {
            background-color: rgba(0, 0, 0, 0.7); /* Semi-transparent black background */
            padding: 20px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            text-align: center;
        }

        .login-container h1 {
            font-size: 2rem;
            margin-bottom: 10px;
        }

        .login-container h2 {
            font-size: 1.5rem;
            margin-bottom: 20px;
        }

        /* Styling for form inputs */
        .login-container input[type="text"],
        .login-container input[type="password"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            box-sizing: border-box;
        }

        /* Styling for submit button */
        .login-container input[type="submit"] {
            background-color: #28a745;
            color: #fff;
            border: none;
            border-radius: 5px;
            padding: 10px 15px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
            width: 100%;
        }

        .login-container input[type="submit"]:hover {
            background-color: #218838;
        }

        /* Responsive design for smaller screens */
        @media (max-width: 600px) {
            .login-container {
                width: 90%;
                padding: 15px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h1>Chef Booking</h1>
        <h2>Admin Login</h2>
        <form action="A01_adminLogin" method="POST">
            <input type="text" name="Aemail" placeholder="Enter email" required><br>
            <input type="password" name="Apasword" placeholder="Enter password" required><br>
            <input type="submit" value="Login">
        </form>
    </div>
</body>
</html>
