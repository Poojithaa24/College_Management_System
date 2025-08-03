<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5faff;
      color: #2c3e50;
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

  <div class="form-wrapper">
    <%
      try {
        String s1 = request.getParameter("u1");

        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        PreparedStatement pst = con.prepareStatement(
            "INSERT INTO fees VALUES (?, ?, ?, ?, ?)");

        pst.setString(1, s1);
        pst.setString(2, "80000");
        pst.setString(3, "0");
        pst.setString(4, "80000");
        pst.setString(5, "Not Paid");

        pst.executeUpdate();
    %>
        <div class="success">Fees Added Successfully</div>
    <%
        pst.close();
        con.close();
      } catch (SQLException e) {
          if (e.getErrorCode() == 1) { // ORA-00001: unique constraint violation
    %>
            <div class="error">Fees Already Added for this Student</div>
    <%
          } else {
    %>
            <div class="error">SQL Error: <%= e.getMessage() %></div>
    <%
          }
      } catch (Exception e) {
    %>
        <div class="error">Error: <%= e.getMessage() %></div>
    <%
      }
    %>
  </div>

</body>
</html>
