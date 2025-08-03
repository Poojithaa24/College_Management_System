<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
  <title>Staff Registration</title>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5faff;
      color: #2c3e50;
    }

    .header {
      display: flex;
      align-items: center;
      justify-content: center;
      height: 70px;
      color: #2c3e50;
      font-weight: bold;
      font-size: 28px;
      margin-bottom: 10px;
    }

    .form-wrapper {
      background-color: #ffffff;
      border-radius: 12px;
      box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
      width: 400px;
      padding: 25px;
      margin: 0 auto;
      text-align: center;
    }

    .success {
      color: green;
      font-size: 20px;
      margin-top: 20px;
      margin-bottom: 20px;
    }

    .error {
      color: red;
      font-size: 18px;
      margin-top: 20px;
    }
  </style>
</head>
<body>

  <div class="header">
    Staff Registration
  </div>

  <div class="form-wrapper">
    <%
      try {
        String s1 = (String) session.getAttribute("no");
        String s2 = request.getParameter("t2");
        String s3 = request.getParameter("t3");
        String s4 = request.getParameter("t4");
        String s5 = request.getParameter("t5");
        String s6 = request.getParameter("t6");
        String s7 = request.getParameter("t7");
        String s8 = (String) session.getAttribute("date");

        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        PreparedStatement pst = con.prepareStatement(
            "INSERT INTO Staff VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?,?)");

        pst.setString(1, s1);
        pst.setString(2, s2);
        pst.setString(3, s3);
        pst.setString(4, s4);
        pst.setString(5, s5);
        pst.setString(6, s6);
        pst.setString(7, s7);
        pst.setString(8, s8);
        pst.setString(9, "Active");
        pst.setString(10, "Logged out");

        pst.executeUpdate();
    %>
        <div class="success">Staff Registered Successfully</div>
    <%
        pst.close();
        con.close();
      } catch (Exception e) {
    %>
        <div class="error">Error: <%= e.getMessage() %></div>
    <%
      }
    %>
  </div>

</body>
</html>
