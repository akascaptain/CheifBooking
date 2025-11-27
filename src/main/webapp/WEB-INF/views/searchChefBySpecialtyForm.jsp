<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Chef by Specialty</title>
    <style>
        /* General body styling */
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://i.pinimg.com/736x/1d/7c/73/1d7c73edbffe7663c47ff25b28feb92f.jpg'); /* Replace with your image link */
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

        /* Form container styling */
        .form-container {
            background-color: rgba(0, 0, 0, 0.7); /* Transparent black background */
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.5);
            text-align: center;
        }

        .form-container h2 {
            color: #f4a261;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
        }

        button {
            background-color: #e76f51;
            color: #fff;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        button:hover {
            background-color: #d64933;
            transform: scale(1.05);
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .form-container {
                width: 90%;
            }

            button {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Search for Chefs by Specialty</h2>
        <form action="searchChefBySpecialty" method="post">
            <label for="chspecialty">Enter Specialty:</label>
            <input type="text" id="chspecialty" name="chspecialty" required>
            <button type="submit">Search</button>
        </form>
    </div>
</body>
</html>
