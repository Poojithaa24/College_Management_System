<%@ page import="java.sql.*" %>
<%
  String selectedClass = request.getParameter("class");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Select Class and Date</title>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5faff;
      color: #2c3e50;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .container {
      background: white;
      padding: 30px 40px;
      border-radius: 14px;
      box-shadow: 0 10px 25px rgba(44, 62, 80, 0.1);
      max-width: 400px;
      width: 100%;
      text-align: center;
    }

    label {
      display: block;
      font-weight: 600;
      margin: 20px 0 10px;
      font-size: 1.1rem;
    }

    select, input[type="text"] {
      width: 100%;
      padding: 10px 14px;
      border: 2px solid #2c3e50;
      border-radius: 8px;
      font-size: 1rem;
      background-color: #f5faff;
      color: #2c3e50;
      margin-bottom: 20px;
    }

    input[type="submit"] {
      background-color: #2c3e50;
      color: #f5faff;
      padding: 12px 30px;
      font-size: 1.1rem;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      font-weight: 700;
    }

    input[type="submit"]:hover {
      background-color: #1a2738;
    }
  </style>
</head>
<body>
  <div class="container">
    <!-- Form 1: Select Class -->
    <form method="get" action="modifyAttendance.jsp">
      <label for="class">Enter Class:</label>
      <input type="text" name="class" id="class" value="<%= selectedClass != null ? selectedClass : "" %>" required />
      <input type="submit" value="Load Dates" />
    </form>

    <% if (selectedClass != null && !selectedClass.trim().isEmpty()) { %>
      <!-- Form 2: Select Date -->
      <form method="get" action="modifyAttendance1.jsp">
        <input type="hidden" name="class" value="<%= selectedClass %>" />
        <label for="date">Select Date:</label>
        <select name="date" id="date" required>
          <option value="" disabled selected>-- Select Date --</option>
          <%
            try {
              Class.forName("oracle.jdbc.driver.OracleDriver");
              Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

              String sql = "SELECT DISTINCT TO_CHAR(att_date, 'YYYY-MM-DD') AS att_date FROM attendance WHERE class = ? ORDER BY att_date DESC";
              PreparedStatement stmt = con.prepareStatement(sql);
              stmt.setString(1, selectedClass);
              ResultSet rs = stmt.executeQuery();

              while (rs.next()) {
                  String date = rs.getString("att_date");
          %>
                  <option value="<%= date %>"><%= date %></option>
          <%
              }

              rs.close();
              stmt.close();
              con.close();
            } catch (Exception e) {
          %>
              <option disabled>Error: <%= e.getMessage() %></option>
          <%
            }
          %>
        </select>
        <input type="submit" value="Show Attendance" />
      </form>
    <% } %>
  </div>
</body>
</html>
