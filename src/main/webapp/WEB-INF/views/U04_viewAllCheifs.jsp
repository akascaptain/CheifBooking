<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.akash.JavaClasses.Chef" %>
<%@ page import="com.akash.Dao.ChefDAO" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>View Chefs</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url('https://i.pinimg.com/736x/58/d6/60/58d6607f1847788a169e8373ef2808de.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
            color: #333;
        }
        .container {
            width: 90%;
            margin: 40px auto;
            background-color: rgba(255, 255, 255, 0.9);
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            text-align: center;
            color: #007BFF;
            margin-bottom: 20px;
        }
        .search-container {
            margin: 20px auto;
            text-align: center;
        }
        .search-container input {
            padding: 10px;
            width: 300px;
            border: 1px solid #ccc;
            border-radius: 5px;
            margin-right: 10px;
        }
        .search-container button {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        .search-container button:hover {
            background-color: #218838;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        table, th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #007BFF;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .btn {
            padding: 8px 15px;
            text-decoration: none;
            background-color: #007BFF;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>View Chefs</h1>

        <!-- Search Form -->
        <div class="search-container">
            <form action="searchChefBySpecialty" method="post">
                <label for="specialty">Search by Specialty:</label>
                <input type="text" id="specialty" name="chspecialty" placeholder="Enter chef specialty" required>
                <button type="submit">Search</button>
            </form>
        </div>

        <!-- Chefs List Table -->
        <%
            // Fetch the list of chefs from the request attribute set by the controller
            List<Chef> chefs = (List<Chef>) request.getAttribute("chefList");
        %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Specialty</th>
                    <th>Open Time</th>
                    <th>Close Time</th>
                    <th>City</th>
                    <th>Contact</th>
                    <th>Email</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% 
                if (chefs != null && !chefs.isEmpty()) {
                    for (Chef chef : chefs) {
                %>
                <tr>
                    <td><%= chef.getChid() %></td>
                    <td><%= chef.getChname() %></td>
                    <td><%= chef.getChspecialty() %></td>
                    <td><%= chef.getChopenTime() %></td>
                    <td><%= chef.getChcloseTime() %></td>
                    <td><%= chef.getChcity() %></td>
                    <td><%= chef.getChcontact() %></td>
                    <td><%= chef.getChemail() %></td>
                    <td><%= chef.getChstatus() %></td>
                    <td>
                        <a href="bookChef?chid=<%= chef.getChid() %>" class="btn">Book</a>
                    </td>
                </tr>
                <% 
                    }
                } else {
                %>
                <tr>
                    <td colspan="10" style="text-align: center;">No chefs found</td>
                </tr>
                <% 
                } 
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
