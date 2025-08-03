<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Welcome - College Management System</title>
  <style>
    /* Background and text colors matching sidebar style */
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      background-color: #f5faff; /* same as sidebar bg */
      color: #2c3e50; /* sidebar text color */
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      text-align: center;
    }

    .welcome-box {
      background: white;
      border-radius: 15px;
      padding: 40px 50px;
      box-shadow: 0 6px 20px rgba(44, 62, 80, 0.15);
      max-width: 600px;
      width: 90%;
    }

    .welcome-box h1 {
      font-weight: 700;
      font-size: 2.5rem;
      margin-bottom: 15px;
      color: #2c3e50;
    }

    .welcome-box p {
      font-size: 1.2rem;
      color: #4ca1af; /* a nice accent color from sidebar gradient */
      margin-top: 0;
    }

    /* Optional subtle animation */
    .welcome-box {
      animation: fadeIn 1s ease forwards;
      opacity: 0;
    }

    @keyframes fadeIn {
      to {
        opacity: 1;
      }
    }
  </style>
</head>
<body>
  <div class="welcome-box" role="main" aria-label="Welcome Message">
    <h1>Welcome to the College Management System</h1>
    <p>View the attendance and marks of the students efficiently.</p>
  </div>
</body>
</html>
