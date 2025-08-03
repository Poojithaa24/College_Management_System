<%@ page import="java.sql.*" %>
<html>
<head>
  <style>
    /* Reset */
    * {
      box-sizing: border-box;
    }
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
      padding: 35px 45px;
      border-radius: 14px;
      box-shadow: 0 12px 30px rgba(44, 62, 80, 0.15);
      width: 400px;
      max-width: 90vw;
      text-align: center;
    }
    h2 {
      font-weight: 700;
      font-size: 1.8rem;
      margin-bottom: 25px;
      color: #1a2b47;
      letter-spacing: 0.05em;
    }
    p.message {
      font-weight: 600;
      font-size: 1.1rem;
      margin: 20px 0 30px 0;
      color: #27ae60; /* default success green */
    }
    p.error {
      color: #e74c3c;
    }
    a.button {
      display: inline-block;
      padding: 12px 25px;
      border-radius: 12px;
      background-color: #1a2b47;
      color: #f5faff;
      font-weight: 700;
      text-decoration: none;
      cursor: pointer;
      transition: background-color 0.3s ease, box-shadow 0.3s ease;
      user-select: none;
    }
    a.button:hover {
      background-color: #0f1a2d;
      box-shadow: 0 5px 15px rgba(15, 26, 45, 0.4);
    }
  </style>
</head>
<body>
  <div class="container">
<%
  String studentId = request.getParameter("studentId");
  String selectedClass = request.getParameter("class");
  String subj1 = request.getParameter("subject1");
  String subj2 = request.getParameter("subject2");
  String subj3 = request.getParameter("subject3");

  if (studentId == null || studentId.trim().isEmpty() || subj1 == null || subj2 == null || subj3 == null
      || subj1.trim().isEmpty() || subj2.trim().isEmpty() || subj3.trim().isEmpty()) {
%>
    <h2>Input Error</h2>
    <p class="message error">Missing data! Please fill all fields.</p>
    <a href="addMarks.jsp" class="button">Go Back</a>
<%
  } else {
    Connection con = null;
    PreparedStatement ps = null;
    try {
      Class.forName("oracle.jdbc.driver.OracleDriver");
      con = DriverManager.getConnection(
          "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

      String sql = "INSERT INTO marks (stid, stclass, sub1, sub2, sub3) VALUES (?, ?, ?, ?, ?)";
      ps = con.prepareStatement(sql);
      ps.setString(1, studentId);
      ps.setString(2, selectedClass);
      ps.setInt(3, Integer.parseInt(subj1));
      ps.setInt(4, Integer.parseInt(subj2));
      ps.setInt(5, Integer.parseInt(subj3));

      int rows = ps.executeUpdate();
      if (rows > 0) {
%>
        <h2>Success!</h2>
        <p class="message">Marks saved successfully!</p>
        <a href="addMarks.jsp" class="button">Add Marks for Another Student</a>
<%
      } else {
%>
        <h2>Failure</h2>
        <p class="message error">Failed to save marks. Please try again.</p>
        <a href="addMarks.jsp" class="button">Try Again</a>
<%
      }
    } catch (Exception e) {
%>
      <h2>Error</h2>
      <p class="message error">Error: <%= e.getMessage() %></p>
      <a href="addMarks.jsp" class="button">Go Back</a>
<%
    } finally {
      if (ps != null) try { ps.close(); } catch (Exception e) {}
      if (con != null) try { con.close(); } catch (Exception e) {}
    }
  }
%>
  </div>
</body>
</html>
