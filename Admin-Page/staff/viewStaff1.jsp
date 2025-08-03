<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
  <title>Staff Details</title>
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

  <div class="header">Staff Details</div>

  <div class="form-wrapper">
    <%
      try {
        String s1 = request.getParameter("staffId");
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        ResultSet rs = con.createStatement().executeQuery("SELECT * FROM staff WHERE sid='" + s1 + "'");

        if (rs.next()) {
          String status = rs.getString(9); 
          if ("Active".equalsIgnoreCase(status)) {
            String x = "/CMS"+rs.getString(5);
            out.println("<div class='detail'><strong>Staff ID:</strong> " + rs.getString(1) + "</div>");
            out.println("<div class='detail'><strong>Name:</strong> " + rs.getString(2) + "</div>");
            out.println("<div class='detail'><strong>Email:</strong> " + rs.getString(3) + "</div>");
            out.println("<div class='detail'><strong>Phone Number:</strong> " + rs.getString(4) + "</div>");
            out.println("<div class='detail'><strong>Photo:</strong><br><img src='" + x + "' alt='Staff Photo' style='max-width: 100%; height: auto; border-radius: 8px;' /></div>");
            out.println("<div class='detail'><strong>Date of Birth:</strong> " + rs.getString(6) + "</div>");
            out.println("<div class='detail'><strong>Gender:</strong> " + rs.getString(7) + "</div>");
            out.println("<div class='detail'><strong>Joining Date:</strong> " + rs.getString(8) + "</div>");
          } else {
    %>
            <div class="not-found">No staff found with ID <strong><%= s1 %></strong></div>
    <%
          }
        } else {
    %>
          <div class="not-found">No staff found with ID <strong><%= s1 %></strong></div>
    <%
        }

        rs.close();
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
