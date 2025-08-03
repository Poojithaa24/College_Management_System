<!DOCTYPE html>
<html>
<head>
  <title>View Student Details</title>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5faff; /* same as text color */
      color: #2c3e50;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .form-container {
      background-color: white;
      padding: 30px 40px;
      border-radius: 15px;
      box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.1);
      width: 400px;
      text-align: center;
    }

    .form-container h1 {
      margin-bottom: 20px;
      font-size: 26px;
      color: #2c3e50;
    }

    input[type="text"] {
      width: 100%;
      padding: 12px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 16px;
      margin-top: 10px;
      margin-bottom: 20px;
      box-sizing: border-box;
    }
    input[type="date"] {
      width: 100%;
      padding: 12px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 16px;
      margin-top: 10px;
      margin-bottom: 20px;
      box-sizing: border-box;
    }

    input[type="submit"] {
      padding: 10px 25px;
      background-color: #2c3e50;
      color: white;
      border: none;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
      background-color: #1a252f;
    }
  </style>
</head>
<body>

  <div class="form-container">
    <h1>View Attendance of the students</h1>
    <form action="viewAttendance1.jsp" method="get">
      <input type="text" name="class" placeholder="Enter class" required>
      <input type="date" name="date" placeholder="Date" required>
      <input type="submit" value="View Details">
    </form>
  </div>

</body>
</html>
