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
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .container {
      background: #ffffff;
      padding: 30px 40px;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(44, 62, 80, 0.1);
      width: 400px;
      box-sizing: border-box;
      text-align: center;
    }

    h2 {
      margin-bottom: 25px;
      font-weight: 700;
      font-size: 1.8rem;
    }

    label {
      display: block;
      margin: 15px 0 8px 0;
      font-weight: 600;
      font-size: 1rem;
      text-align: left;
    }

    input[type="number"] {
      width: 100%;
      padding: 10px 15px;
      font-size: 1rem;
      border: 1.5px solid #ccc;
      border-radius: 8px;
      outline-offset: 0;
      box-sizing: border-box;
      transition: border-color 0.3s ease;
    }

    input[type="number"]:focus {
      border-color: #2c3e50;
    }

    input[type="submit"] {
      margin-top: 30px;
      width: 100%;
      padding: 12px 15px;
      background-color: #2c3e50;
      color: #f5faff;
      font-weight: 700;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      user-select: none;
      font-size: 1rem;
    }

    input[type="submit"]:hover {
      background-color: #1f2a38;
    }

    p {
      font-weight: 600;
      color: #e74c3c;
    }

    .info {
      color: #2980b9;
      font-weight: 600;
      margin-bottom: 20px;
    }

    a.button {
      display: inline-block;
      margin-top: 15px;
      padding: 10px 25px;
      background-color: #2c3e50;
      color: #f5faff;
      border-radius: 8px;
      text-decoration: none;
      font-weight: 700;
      cursor: pointer;
      user-select: none;
    }

    a.button:hover {
      background-color: #1f2a38;
    }
  </style>
</head>
<body>

<%@ page import="java.sql.*" %>
<div class="container">
<%
  String studentId = request.getParameter("studentId");
  String selectedClass = request.getParameter("class");

  if (studentId == null || studentId.trim().isEmpty()) {
%>
    <p>Please select a student.</p>
<%
  } else {
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String studentName = "";
    boolean marksExist = false;

    try {
      Class.forName("oracle.jdbc.driver.OracleDriver");
      con = DriverManager.getConnection(
          "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

      // Get student name
      ps = con.prepareStatement("SELECT stname FROM student WHERE stid = ?");
      ps.setString(1, studentId);
      rs = ps.executeQuery();

      if (rs.next()) {
        studentName = rs.getString("stname");
      }
      rs.close();
      ps.close();

      // Check if marks already exist
      ps = con.prepareStatement("SELECT COUNT(*) FROM marks WHERE stid = ?");
      ps.setString(1, studentId);
      rs = ps.executeQuery();

      if (rs.next()) {
        int count = rs.getInt(1);
        if (count > 0) {
          marksExist = true;
        }
      }

    } catch (Exception e) {
      out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
      if (rs != null) try { rs.close(); } catch (Exception e) {}
      if (ps != null) try { ps.close(); } catch (Exception e) {}
      if (con != null) try { con.close(); } catch (Exception e) {}
    }

    if (marksExist) {
%>
      <h2>Marks Already Entered</h2>
      <p class="info">Marks have already been added for <%= studentName %> (ID: <%= studentId %>).</p>
      <a href="addMarks.jsp" class="button">Go Back to Select Another Student</a>
<%
    } else {
%>
      <h2>Enter Marks for <%= studentName %> (ID: <%= studentId %>)</h2>
      <form action="saveMarks.jsp" method="post" autocomplete="off">
        <input type="hidden" name="studentId" value="<%= studentId %>">
        <input type="hidden" name="class" value="<%= selectedClass %>">

        <label for="subject1">Subject 1 Marks:</label>
        <input type="number" id="subject1" name="subject1" min="0" max="100" required>

        <label for="subject2">Subject 2 Marks:</label>
        <input type="number" id="subject2" name="subject2" min="0" max="100" required>

        <label for="subject3">Subject 3 Marks:</label>
        <input type="number" id="subject3" name="subject3" min="0" max="100" required>

        <input type="submit" value="Save Marks">
      </form>
<%
    }
  }
%>
</div>
</body>
</html>
