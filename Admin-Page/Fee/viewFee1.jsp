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

    .header {
      text-align: center;
      padding: 30px 0 10px;
      font-size: 32px;
      font-weight: bold;
      letter-spacing: 1px;
    }

    .form-wrapper {
      background-color: #ffffff;
      border-radius: 15px;
      box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
      width: 480px;
      padding: 30px;
      margin: 20px auto;
    }

    .detail {
      background-color: #ecf6fc;
      padding: 12px 18px;
      margin: 10px 0;
      border-left: 5px solid #3498db;
      border-radius: 6px;
      font-size: 18px;
      text-align: left;
    }

    .error {
      color: red;
      font-size: 18px;
      text-align: center;
      margin-top: 20px;
    }

    .not-found {
      text-align: center;
      font-size: 20px;
      color: #e67e22;
      margin-top: 20px;
    }
  </style>
</head>
<body>

  <div class="header">Fee Details</div>

  <div class="form-wrapper">
    <%
      try {
        String s1 = request.getParameter("studentId");
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        PreparedStatement pst = con.prepareStatement(
            "SELECT s.stname, f.* FROM student s JOIN fees f ON s.stid = f.stno WHERE f.stno = ?");
        pst.setString(1, s1);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            out.println("<div class='detail'><strong>Student ID:</strong> " + rs.getString("stno") + "</div>");
            out.println("<div class='detail'><strong>Student Name:</strong> " + rs.getString("stname") + "</div>");
            out.println("<div class='detail'><strong>Fees:</strong> " + rs.getString("fee") + "</div>");
            out.println("<div class='detail'><strong>Paid:</strong> " + rs.getString("paid") + "</div>");
            out.println("<div class='detail'><strong>Remaining:</strong> " + rs.getString("rem") + "</div>");
            out.println("<div class='detail'><strong>Status:</strong> " + rs.getString("status") + "</div>");
        } else {
    %>
          <div class="not-found">No fee details found with ID <strong><%= s1 %></strong></div>
    <%
        }

        rs.close();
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
