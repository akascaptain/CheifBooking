<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.akash.JavaClasses.Chef" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>Chefs by Specialty</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url('https://i.pinimg.com/736x/25/8c/f8/258cf89432aa85c8ce8cda125401ab4b.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
            color: #333;
        }
        .container {
            width: 90%;
            margin: 20px auto;
            background-color: rgba(255, 255, 255, 0.9);
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            color: #007BFF;
            margin-bottom: 20px;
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
            background-color: #28a745;
            color: white;
            border-radius: 5px;
            cursor: pointer;
            display: inline-block;
            margin: 5px 0;
        }
        .btn:hover {
            background-color: #218838;
        }
        .btn-secondary {
            background-color: #007BFF;
        }
        .btn-secondary:hover {
            background-color: #0056b3;
        }
        .center {
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Chefs Specializing in "<%= request.getAttribute("searchQuery") %>"</h2>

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
                    <th>City</th>
                    <th>Contact</th>
                    <th>Email</th>
                    <th>Action</th>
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
                    <td><%= chef.getChcity() %></td>
                    <td><%= chef.getChcontact() %></td>
                    <td><%= chef.getChemail() %></td>
                    <td>
                        <a href="bookChef?chid=<%= chef.getChid() %>" class="btn">Book</a>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="7" style="text-align: center;">No chefs found for "<%= request.getAttribute("searchQuery") %>"</td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
        
        <div class="center">
            <a href="searchChefBySpecialtyForm" class="btn btn-secondary">Search Again</a>
        </div>
    </div>
</body>
</html>
