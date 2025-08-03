<!DOCTYPE html>
<html>
<head>
  <title>Delete Student Details</title>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5faff;
      color: #2c3e50;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .form-container {
      background-color: #ffffff;
      padding: 40px 50px;
      border-radius: 15px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
      width: 420px;
      text-align: center;
    }

    .form-container h1 {
      font-size: 28px;
      margin-bottom: 10px;
      color: #2c3e50;
    }

    .form-container h3 {
      font-size: 18px;
      font-weight: normal;
      margin-bottom: 20px;
      color: #34495e;
    }

    input[type="text"] {
      width: 100%;
      padding: 12px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 16px;
      margin-bottom: 20px;
      box-sizing: border-box;
      transition: border-color 0.3s ease;
    }

    input[type="text"]:focus {
      border-color: #3498db;
      outline: none;
    }

    input[type="submit"] {
      padding: 12px 30px;
      background-color: #2c3e50;
      color: #ffffff;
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
    <h1>Delete Student Details</h1>
    <form action="deleteStudent1.jsp" method="get">
      <h3>Enter Student ID to delete:</h3>
      <input type="text" name="studentId" placeholder="Student ID" required>
      <input type="submit" value="Delete">
    </form>
  </div>

</body>
</html>
