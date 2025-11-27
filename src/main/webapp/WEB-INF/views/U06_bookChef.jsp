<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="com.akash.JavaClasses.Chef" %>
<%@ page import="com.akash.JavaClasses.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Chef</title>
</head>
<body>
    <%
        // Retrieve the chef and user details from request attributes
        //Chef chef = (Chef) request.getAttribute("chef");
        //Integer userId = (Integer) request.getAttribute("userId");
        
        // Safely retrieve logged-in user from session
    User user = (User) request.getSession().getAttribute("loggedInUser");

    // Check for null user and handle gracefully
    if (user == null) {
        out.println("<p style='color: red;'>Error: User not logged in. Please log in again.</p>");
        return; // Stop rendering the page if user is null
    }

    // Retrieve chef details from request
    Chef chef = (Chef) request.getAttribute("chef");
        
    %>

    <h2>Book Chef: <%= chef.getChname() %></h2>
    <form action="submitBooking" method="post">
        <!-- Booking Details -->
        <label for="details">Booking Details:</label>
        <textarea id="details" name="bookingDetails" required></textarea><br>

        <!-- Booking Date -->
        <label for="date">Date:</label>
        <input type="date" id="date" name="bookingDate" required><br>

        <!-- Booking Time -->
        <label for="time">Time:</label>
        <input type="time" id="time" name="bookingTime" required><br>

        <!-- Status -->
        <label for="status">Status:</label>
        <input type="text" id="status" name="status" value="Pending" readonly="readonly"><br>

        <!-- User ID -->
        <label for="userId">User ID:</label>
        <input type="text" id="userId" name="userId" value="<%= user.getUid() %>" readonly="readonly"><br>

        <!-- Chef ID -->
        <label for="chefId">Chef ID:</label>
        <input type="text" id="chefId" name="chefId" value="<%= chef.getChid() %>" readonly="readonly"><br>

        <!-- Submit Button -->
        <button type="submit">Book</button>
    </form>
</body>
</html>
