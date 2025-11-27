<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>
    <style>
        /* General styling for body */
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://i.pinimg.com/736x/23/8e/02/238e020d4fa67957be35305c6ea77a13.jpg'); /* Replace with your image link */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            margin: 0;
            padding: 0;
            color: #fff;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Header styling */
        h2 {
            margin-top: 20px;
            color: #f4a261;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.7);
            font-size: 2rem;
        }

        h3 {
            color: #e76f51;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
            margin-top: 30px;
        }

        /* Dashboard links styling */
        .links {
            margin: 20px 0;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        a {
            color: #fff;
            background-color: rgba(244, 162, 97, 0.9);
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 1.2rem;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            transition: all 0.3s ease;
            text-align: center;
            max-width: 300px;
        }

        a:hover {
            background-color: rgba(231, 111, 81, 1);
            transform: scale(1.05);
        }

        /* List styling */
        ul {
            list-style-type: none;
            padding: 0;
            margin: 0;
            max-width: 600px;
            width: 100%;
        }

        ul li {
            background-color: rgba(255, 255, 255, 0.8);
            color: #333;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 10px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.3);
            font-size: 1rem;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h2>Welcome, User!</h2>
    <div class="links">
        <a href="uploadImage">Upload Dish Image</a>
        <a href="viewBookings">View Your Bookings</a>
        <a href="view_chef">View All Chefs</a>
        <a href="searchChefBySpecialtyForm">Search Chef by Specialty</a>
        <a href="viewBookingStatus">View Booking Status</a>
    </div>
    <h3>Recommended Chefs</h3>
    
</body>
</html>
