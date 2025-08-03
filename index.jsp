<!DOCTYPE html>
<html>
<head>
  <title>College Management System - Login</title>
  <style>
    body {
      background-color: #f5faff; /* background */
      color: #2c3e50; /* text color */
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      padding: 0;
    }

    .header {
      background: linear-gradient(to right, #2c3e50, #4ca1af);
      display: flex;
      align-items: center;
      justify-content: center;
      height: 70px;
      padding: 0 20px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
      color: white;
      font-weight: bold;
      font-size: 28px;
      text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.3);
      margin-bottom: 30px;
    }

    h3 {
      color: #34495e;
      margin-top: 0;
      margin-bottom: 20px;
    }

    .login-wrapper {
      background-color: #ffffff;
      border-radius: 12px;
      box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
      width: 400px;
      padding: 25px;
      margin: 0 auto 50px auto; /* center horizontally */
      color: #2c3e50;
    }

    select, input[type="text"], input[type="password"] {
      padding: 8px;
      width: 100%;
      border-radius: 5px;
      border: 1px solid #ccc;
      font-size: 16px;
      color: #2c3e50;
    }

    input[type="submit"] {
      padding: 10px 25px;
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      margin-top: 20px;
    }
  </style>
</head>
<body>

  <div class="header">
    College Management System
  </div>

  <center>
    <h3>Please login to continue</h3>

    <form action="verify.jsp" method="post">
      <div class="login-wrapper">
        <table border="0" cellpadding="10" style="width: 100%; font-size: 16px;">
          <tr>
            <th align="left" style="width: 40%;">User Type:</th>
            <td style="width: 60%;">
              <select name="t1" required>
                <option value="">--- Select ---</option>
                <option value="Admin">Admin</option>
                <option value="Staff">Staff</option>
                <option value="Student">Student</option>
              </select>
            </td>
          </tr>
          <tr>
            <th align="left">User Name:</th>
            <td>
              <input type="text" name="t2" required>
            </td>
          </tr>
          <tr>
            <th align="left">Password:</th>
            <td>
              <input type="password" name="t3" required>
            </td>
          </tr>
        </table>

        <div style="text-align: center;">
          <input type="submit" value="Login" name="b1">
        </div>
      </div>
    </form>
  </center>

</body>
</html>
