<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
  <title>Student Details</title>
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

  <div class="header">Student Details</div>

  <div class="form-wrapper">
    <%
      String s1 = request.getParameter("studentId");
      try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        String checkSql = "SELECT Status FROM Student WHERE STID = ?";
        PreparedStatement checkStmt = con.prepareStatement(checkSql);
        checkStmt.setString(1, s1);
        ResultSet rs = checkStmt.executeQuery();

        if (rs.next()) {
          String status = rs.getString("Status");
          if ("Inactive".equalsIgnoreCase(status)) {
            out.println("<div class='not-found'>No Student found with SID: <strong>" + s1 + "</strong></div>");
          } else {
            String updateSql = "UPDATE Student SET Status = ? WHERE STID = ?";
            PreparedStatement pst = con.prepareStatement(updateSql);
            pst.setString(1, "Inactive");
            pst.setString(2, s1);
            int rowsUpdated = pst.executeUpdate();

            if (rowsUpdated > 0) {
              out.println("<div style='color:green;'>Student details are deleted successfully.</div>");
            } else {
              out.println("<div style='color:red;'>Failed to update status for ID: " + s1 + "</div>");
            }

            pst.close();
          }
        } else {
          out.println("<div class='not-found'>No staff found with SID: <strong>" + s1 + "</strong></div>");
        }

        rs.close();
        checkStmt.close();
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
