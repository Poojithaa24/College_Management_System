<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String s1 = (String)session.getAttribute("stid");
%>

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
      text-align: left;
    }

    .detail {
      background-color: #ecf6fc;
      padding: 12px 18px;
      margin: 10px 0;
      border-left: 5px solid #3498db;
      border-radius: 6px;
      font-size: 18px;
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

  <div class="header">Marks of the student</div>

  <div class="form-wrapper">
    <%
      
      if (s1 == null || s1.trim().isEmpty()) {
    %>
        <div class="error">Student ID is missing. Please provide a valid Student ID.</div>
    <%
      } else {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
          Class.forName("oracle.jdbc.driver.OracleDriver");
          con = DriverManager.getConnection(
              "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

          // Use JOIN to get student name and marks in one query
          String sql = "SELECT s.stname, m.stid, m.stclass, m.sub1, m.sub2, m.sub3 " +
                       "FROM student s INNER JOIN marks m ON s.stid = m.stid " +
                       "WHERE s.stid = ?";
          ps = con.prepareStatement(sql);
          ps.setString(1, s1.trim());
          rs = ps.executeQuery();

          if (rs.next()) {
    %>
            <div class="detail"><strong>Student ID:</strong> <%= rs.getString("stid") %></div>
            <div class="detail"><strong>Student Name:</strong> <%= rs.getString("stname") %></div>
            <div class="detail"><strong>Class:</strong> <%= rs.getString("stclass") %></div>
            <div class="detail"><strong>Subject 1 Marks:</strong> <%= rs.getInt("sub1") %></div>
            <div class="detail"><strong>Subject 2 Marks:</strong> <%= rs.getInt("sub2") %></div>
            <div class="detail"><strong>Subject 3 Marks:</strong> <%= rs.getInt("sub3") %></div>
    <%
          } else {
    %>
            <div class="not-found">No marks found for student ID <strong><%= s1 %></strong>.</div>
    <%
          }
        } catch (Exception e) {
    %>
          <div class="error">Error: <%= e.getMessage() %></div>
    <%
        } finally {
          if (rs != null) try { rs.close(); } catch (Exception e) {}
          if (ps != null) try { ps.close(); } catch (Exception e) {}
          if (con != null) try { con.close(); } catch (Exception e) {}
        }
      }
    %>
  </div>

</body>
</html>
