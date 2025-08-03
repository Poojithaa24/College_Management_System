<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Admin Sidebar - College Management System</title>
  <style>
    * {
      box-sizing: border-box;
    }

    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      background-color: #f5faff;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      display: flex;
      overflow: hidden;
    }

    .sidebar {
      width: 250px;
      background-color: #f5faff; /* lighter background */
      padding: 30px 20px;
      display: flex;
      flex-direction: column;
      color: #2c3e50; /* dark text */
      box-shadow: 3px 0 10px rgba(0, 0, 0, 0.1);
      border-radius: 0 12px 12px 0;
    }

    .sidebar h1 {
      font-size: 24px;
      margin-bottom: 35px;
      font-weight: 700;
      border-bottom: 2px solid #d1e6f1; /* lighter border */
      padding-bottom: 12px;
      text-align: center;
      color: #2c3e50;
    }

    .sidebar a {
      text-decoration: none;
      color: #2c3e50; /* dark text */
      font-size: 17px;
      padding: 12px 16px;
      border-radius: 8px;
      margin-bottom: 12px;
      display: flex;
      align-items: center;
      transition: all 0.3s ease;
      font-weight: 500;
    }

    .sidebar a:hover {
      background-color: #d1e6f1; /* subtle light blue hover */
      transform: translateX(5px);
      border-left: 4px solid #4ca1af; /* blue accent */
      padding-left: 12px;
    }

    .sidebar a:last-child {
      margin-top: auto; /* pushes logout to bottom */
      background-color: #eaf5fb; /* very light */
      color: #2c3e50;
    }

    .sidebar a:last-child:hover {
      background-color: #c6e1f9;
    }
  </style>
</head>
<body>
  <div class="sidebar" role="navigation" aria-label="Admin Sidebar">
    <h1>Admin Panel</h1>
    <a href="Admin-Page/staff/staffInfo.jsp" target="f3">Staff Information</a>
    <a href="Admin-Page/student/studentInfo.jsp" target="f3">Student Information</a>
    <a href="Admin-Page/Fee/feeInfo.jsp" target="f3">Fee Information</a>

    <%
    int no = 0;
    try {
      Class.forName("oracle.jdbc.driver.OracleDriver");
      Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");
      Statement stmt = con.createStatement();
      ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM bonafide_requests WHERE status = 'Pending'");
      
      if (rs.next()) {
        no = rs.getInt(1);
      }
      con.close();
    } catch (Exception e) {
      e.printStackTrace();
    }
    %>
    <a href="Admin-Page/Verify_Documents_Admin/verifyDocuments.jsp" target=f3>Document Verification(<%=no%>)</a>
    <a href="index.jsp" target="_top">Log Out</a>
  </div>
</body>
</html>
