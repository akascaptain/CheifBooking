<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.akash.JavaClasses.User" %>
<%@ page import="com.akash.Dao.UserDao" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>View Users</title>
    <style>
        /* General body styling */
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://i.pinimg.com/736x/e7/7a/9a/e77a9ac0c6cf71149dc78e7c48aa3f57.jpg'); /* Replace with your desired image URL */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* Container styling */
        .container {
            width: 90%;
            margin: auto;
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent background */
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            margin-top: 40px;
        }

        /* Header styling */
        h1 {
            text-align: center;
            color: #007bff;
            margin-bottom: 20px;
        }

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }

        table, th, td {
            border: 1px solid #ddd;
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #ddd;
        }

        /* Styling for action links/buttons */
        a {
            color: #007bff;
            text-decoration: none;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }

        button {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background-color: #c82333;
        }

        /* Responsive styling */
        
        @media (max-width: 768px) {
            table {
                font-size: 14px;
            }

            h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>View Users</h1>
        <%
            // Fetch the list of users from the request attribute set by the controller.
            List<User> users = (List<User>) request.getAttribute("userList");
        %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>City</th>
                    <th>Contact</th>
                    <th>Address</th>
                    <th>Pincode</th>
                    <th>Email</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% 
                if (users != null && !users.isEmpty()) {
                    for (User user : users) {
                %>
                <tr>
                    <td><%= user.getUid() %></td>
                    <td><%= user.getUname() %></td>
                    <td><%= user.getUcity() %></td>
                    <td><%= user.getUcontact() %></td>
                    <td><%= user.getUaddress() %></td>
                    <td><%= user.getUpincode() %></td>
                    <td><%= user.getUemail() %></td>
                    <td>
                        <a href="editUser?Uid=<%= user.getUid() %>">Edit</a> |
                        <form action="deleteUser" method="post" style="display:inline;">
                            <input type="hidden" name="Uid" value="<%= user.getUid() %>">
                            <button type="submit" onclick="return confirm('Are you sure you want to delete this user?')">Delete</button>
                        </form>
                    </td>
                </tr>
                <% 
                    }
                } else {
                %>
                <tr>
                    <td colspan="8" style="text-align: center;">No users found</td>
                </tr>
                <% 
                } 
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
