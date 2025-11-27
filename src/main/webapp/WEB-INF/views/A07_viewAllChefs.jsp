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
        table {
            width: 90%;
            border-collapse: collapse;
            margin: 20px auto;
        }
        table, th, td {
            border: 1px solid #000;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: #f2f2f2;
        }
        .container {
            width: 95%;
            margin: auto;
        }
        .btn {
            padding: 5px 10px;
            text-decoration: none;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .search-container {
            margin: 20px auto;
            text-align: center;
        }
        .search-container input {
            padding: 5px;
            width: 300px;
            margin-right: 10px;
        }
        .search-container button {
            padding: 5px 10px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 3px;
            cursor: pointer;
        }
        .search-container button:hover {
            background-color: #218838;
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
                        <a href="editChef?chid=<%= chef.getChid() %>" class="btn">Edit</a>
                        <form action="deleteUser" method="post" style="display:inline;">
                            <input type="hidden" name="chid" value="<%= chef.getChid() %>">
                            <button type="submit" class="btn" onclick="return confirm('confirm Booking?')">Book</button>
                        </form>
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
