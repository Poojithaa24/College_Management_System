<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Attendance</title>
  <style>
    /* Your existing styles here */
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
    input[type="submit"] {
      margin-top: 30px;
      padding: 12px;
      border: none;
      border-radius: 6px;
      background-color: #2c3e50;
      color: #f5faff;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
    }
  </style>
</head>
<body>

  <div class="header">Attendance Details</div>

  <div class="form-wrapper">
    <%
      String selectedClass = request.getParameter("class");
      String selectedDate = request.getParameter("date");

      if (selectedClass == null || selectedClass.trim().isEmpty() ||
          selectedDate == null || selectedDate.trim().isEmpty()) {
    %>
        <div class="error">Class and Date parameters are required.</div>
    <%
      } else {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
          Class.forName("oracle.jdbc.driver.OracleDriver");
          con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

          String sql = "SELECT DISTINCT a.student_id, s.stname, a.status " +
                       "FROM attendance a " +
                       "JOIN student s ON a.student_id = s.stid " +
                       "WHERE a.class = ? AND a.att_date = TO_DATE(?, 'YYYY-MM-DD') " +
                       "ORDER BY a.student_id";

          ps = con.prepareStatement(sql);
          ps.setString(1, selectedClass);
          ps.setString(2, selectedDate);

          rs = ps.executeQuery();

          if (!rs.isBeforeFirst()) { // No rows
    %>
            <div class="not-found">
              No attendance records found for Class <strong><%= selectedClass %></strong> on <strong><%= selectedDate %></strong>.
            </div>
    <%
          } else {
    %>
            <form action="updateAttendance.jsp" method="get" autocomplete="off">
              <input type="hidden" name="class" value="<%= selectedClass %>" />
              <input type="hidden" name="date" value="<%= selectedDate %>" />
              <table>
                <thead>
                  <tr>
                    <th>Roll No</th>
                    <th>Name</th>
                    <th>Present / Absent</th>
                  </tr>
                </thead>
                <tbody>
                <%
                  while (rs.next()) {
                    String rollNo = rs.getString("student_id");
                    String name = rs.getString("stname");
                    String status = rs.getString("status");
                %>
                  <tr>
                    <td><%= rollNo %></td>
                    <td><%= name %></td>
                    <td>
                      <label>
                        <input type="radio" name="status_<%= rollNo %>" value="Present" <%= "Present".equalsIgnoreCase(status) ? "checked" : "" %> >
                        Present
                      </label>
                      <label>
                        <input type="radio" name="status_<%= rollNo %>" value="Absent" <%= "Absent".equalsIgnoreCase(status) ? "checked" : "" %> >
                        Absent
                      </label>
                      <input type="hidden" name="rollno_list" value="<%= rollNo %>" />
                    </td>
                  </tr>
                <%
                  }
                %>
                </tbody>
              </table>
              <div style="text-align: center;">
                <input type="submit" value="Update Attendance" />
              </div>
            </form>
    <%
          }
        } catch (Exception e) {
    %>
          <div class="error">Error: <%= e.getMessage() %></div>
    <%
        } finally {
          if (rs != null) try { rs.close(); } catch (SQLException ignored) {}
          if (ps != null) try { ps.close(); } catch (SQLException ignored) {}
          if (con != null) try { con.close(); } catch (SQLException ignored) {}
        }
      }
    %>
  </div>
</body>
</html>
