<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <style>
        /* General styling for body */
        body {
            font-family: 'Arial', sans-serif;
            background-image: url('https://i.pinimg.com/736x/1f/2e/d7/1f2ed796410477e1a734a08a516a7c9e.jpg'); /* Replace with your preferred image URL */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            color: #fff;
        }

        /* Header styling */
        h1 {
            margin: 0;
            font-size: 2.8rem;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.8);
            margin-bottom: 30px;
        }

        /* Dashboard container styling */
        .dashboard {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            padding: 20px;
            width: 100%;
            max-width: 900px;
        }

        /* Option button/card styling */
        .dashboard .option {
            background-color: rgba(0, 123, 255, 0.9); /* Semi-transparent blue */
            color: #fff;
            text-align: center;
            text-decoration: none;
            padding: 15px 20px;
            border-radius: 8px;
            font-size: 1.2rem;
            font-weight: bold;
            width: 200px; /* Uniform width for all buttons */
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.3);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Hover effect for options */
        .dashboard .option:hover {
            background-color: rgba(0, 86, 179, 1); /* Darker blue on hover */
            transform: translateY(-5px); /* Subtle hover animation */
            box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.5);
        }

        /* Responsive styling for small screens */
        @media (max-width: 600px) {
            h1 {
                font-size: 2rem;
            }

            .dashboard .option {
                font-size: 1rem;
                padding: 12px;
                width: 150px; /* Adjust width for smaller screens */
            }
        }
    </style>
</head>
<body>
    <h1>Admin Dashboard</h1>
    <div class="dashboard">
        <a href="viewPendingChef.jsp" class="option">View Pending Chefs</a>
        <a href="view_User" class="option">View Users</a>
        <a href="view_chef" class="option">View Chefs</a>
        <a href="viewApprovedChef.jsp" class="option">View Approved Chefs</a>
        <a href="viewDisapprovedChef.jsp" class="option">View Disapproved Chefs</a>
    </div>
</body>
</html>
