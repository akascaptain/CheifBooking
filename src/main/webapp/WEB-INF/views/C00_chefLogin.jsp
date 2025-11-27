<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chef Login</title>
    <style>
        /* General styling for body */
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://i.pinimg.com/736x/60/36/08/6036087c841864919f849cf928cd7a14.jpg'); /* Replace with your image link */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #fff;
        }

        /* Container for the form */
        .container {
            background-color: rgba(0, 0, 0, 0.7); /* Semi-transparent background */
            padding: 20px 40px;
            border-radius: 10px;
            width: 90%;
            max-width: 400px;
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.5);
        }

        /* Heading style */
        .container h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 2rem;
            color: #f4a261;
        }

        /* Label and input container styling */
        label {
            display: block;
            font-size: 1rem;
            margin-bottom: 5px;
            color: #f4a261;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        /* Button styling */
        button[type="submit"] {
            background-color: #f4a261;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s ease;
        }

        button[type="submit"]:hover {
            background-color: #e76f51;
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .container h2 {
                font-size: 1.8rem;
            }

            button[type="submit"] {
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Chef Login</h2>
        <form action="loginChef" method="post">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html>
