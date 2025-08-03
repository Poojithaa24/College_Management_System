<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
  <title>Attendance</title>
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
      width: 90%;
      max-width: 900px;
      padding: 30px;
      margin: 20px auto;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }

    th, td {
      border: 1px solid #ccc;
      padding: 12px;
      text-align: center;
    }

    th {
      background-color: #eaf4fb;
    }

    tr:nth-child(even) {
      background-color: #fdfefe;
    }

    tr:hover {
      background-color: #f1f9ff;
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

  <div class="header">Attendance Details</div>

  <div class="form-wrapper">
    <%
      String s1 = request.getParameter("class");
      String s2 = request.getParameter("date");

      Connection con = null;
      PreparedStatement ps = null;
      ResultSet rs = null;

      try {
          Class.forName("oracle.jdbc.driver.OracleDriver");
          con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

         String query = "SELECT a.student_id, s.stname, a.class, a.att_date, a.status " +
               "FROM attendance a " +
               "JOIN student s ON a.student_id = s.stid " +
               "WHERE a.class = ? AND a.att_date = TO_DATE(?, 'YYYY-MM-DD')";

          ps = con.prepareStatement(query);
          ps.setString(1, s1);
          ps.setString(2, s2);

          rs = ps.executeQuery();

          boolean found = false;
          if (rs.isBeforeFirst()) {
    %>
            <table>
              <tr>
                <th>Student ID</th>
                <th>Student ID</th>
                <th>Class</th>
                <th>Date</th>
                <th>Status</th>
              </tr>
    <%
              while (rs.next()) {
                  found = true;
    %>
              <tr>
                <td><%= rs.getString("student_id") %></td>
                <td><%= rs.getString("stname") %></td>
                <td><%= rs.getString("class") %></td>
                <td><%= rs.getDate("att_date") %></td>
                <td><%= rs.getString("status") %></td>
              </tr>
    <%
              }
    %>
            </table>
    <%
          } else {
    %>
            <div class="not-found">No attendance records found for Class <strong><%= s1 %></strong> on <strong><%= s2 %></strong>.</div>
    <%
          }

      } catch (Exception e) {
    %>
        <div class="error">Error: <%= e.getMessage() %></div>
    <%
      } finally {
          if (rs != null) try { rs.close(); } catch (SQLException e) {}
          if (ps != null) try { ps.close(); } catch (SQLException e) {}
          if (con != null) try { con.close(); } catch (SQLException e) {}
      }
    %>
  </div>

</body>
</html>
