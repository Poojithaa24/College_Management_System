<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String)session.getAttribute("stid");
%>
<html>
<head>
  <title>Student Attendance</title>
  <style>
    table {
      width: 80%;
      border-collapse: collapse;
      margin: 20px auto;
    }
    th, td {
      border: 1px solid #aaa;
      padding: 10px;
      text-align: center;
    }
    th {
      background-color: #2c3e50;
      color: #fff;
    }
  </style>
</head>
<body>
  <h2 align="center">Your Attendance</h2>
  <%
    if (stid == null) {
        out.println("<p style='color:red;text-align:center;'>Session expired or not logged in.</p>");
    } else {
  %>
  <table>
    <tr>
        <th>Student Id</th>
        <th>Name</th>
      <th>Date</th>
      <th>Status</th>
    </tr>
<%
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        PreparedStatement ps = con.prepareStatement(
            "SELECT s.stid, s.stname, TO_CHAR(m.ATT_DATE, 'YYYY-MM-DD') AS ATT_DATE, m.STATUS " +
            "FROM student s INNER JOIN attendance m ON s.stid = m.student_id " +
            "WHERE s.stid = ?");
        ps.setString(1, stid);

        ResultSet rs = ps.executeQuery();

        boolean hasData = false;
        while (rs.next()) {
            hasData = true;
%>
            <tr>
                <td><%= rs.getString("stid") %></td>
                <td><%= rs.getString("stname") %></td>
                <td><%= rs.getString("ATT_DATE") %></td>
                <td><%= rs.getString("STATUS") %></td>
            </tr>
<%
        }

        if (!hasData) {
%>
            <tr><td colspan="4" style="text-align:center;">No attendance records found.</td></tr>
<%
        }

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
%>
        <tr><td colspan="4" style="color:red; text-align:center;">Error: <%= e.getMessage() %></td></tr>
<%
    }
%>

  </table>
  <% } %>
</body>
</html>
