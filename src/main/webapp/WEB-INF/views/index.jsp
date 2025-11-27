<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Chef Booking - Home</title>
    <style>
        /* Basic styling for the body */
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://i.pinimg.com/736x/2c/c1/56/2cc15671ae9156431d8bcc36468f0bf6.jpg'); /* Replace 'your-image-link-here' with the actual link */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #fff;
            display: flex;
            flex-direction: column;
            align-items: center;
            margin: 0;
            padding: 0;
        }

        /* Styling for header */
        h1 {
            color: #fff;
            margin-top: 50px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }

        h2 {
            color: #ddd;
            margin-top: 30px;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
        }

        /* Container for login options */
        .login-container {
            margin-top: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            background-color: rgba(0, 0, 0, 0.6); /* Transparent background */
            padding: 20px;
            border-radius: 10px;
        }

        /* Styling for each button */
        .login-button {
            background-color: #007bff;
            color: #fff;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin: 10px 0;
            width: 200px;
            transition: background-color 0.3s ease;
            text-align: center;
            box-shadow: 2px 2px 6px rgba(0, 0, 0, 0.3);
        }

        /* Hover effect */
        .login-button:hover {
            background-color: #0056b3;
        }

        /* Registration button styling */
        .register-button {
            background-color: #28a745;
        }

        .register-button:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

<h1>Welcome to Chef Booking Platform</h1>

<!-- Login Options -->
<h2>Login</h2>
<div class="login-container">
    <form action="welcomeAdmin" method="get">
        <input type="submit" value="Login as Admin" class="login-button"/>
    </form>
    <form action="welcomechef" method="get">
        <input type="submit" value="Login as Chef" class="login-button"/>
    </form>
    <form action="welcomeUser" method="get">
        <input type="submit" value="Login as User" class="login-button"/>
    </form>
    <form action="newregister" method="get">
        <input type="submit" value="New One - Register" class="login-button register-button"/>
    </form>
</div>

</body>
</html>
