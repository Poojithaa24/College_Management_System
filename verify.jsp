<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.servlet.*, javax.servlet.http.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Login Result - College Management System</title>
  <style>
    body {
      background-color: #f5faff;
      color: #2c3e50;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      padding: 0;
    }
    .header {
      background: linear-gradient(to right, #2c3e50, #4ca1af);
      display: flex;
      align-items: center;
      justify-content: center;
      height: 70px;
      padding: 0 20px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
      color: white;
      font-weight: bold;
      font-size: 28px;
      text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.3);
      margin-bottom: 30px;
    }
    .message-box {
      margin-top: 100px;
      background-color: #ffffff;
      padding: 30px;
      width: 400px;
      border-radius: 10px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.1);
      text-align: center;
    }
    .error-text {
      color: #e74c3c;
      margin-bottom: 20px;
      font-size: 22px;
    }
    a.back-link {
      text-decoration: none;
      color: #3498db;
      font-weight: bold;
      font-size: 16px;
    }
  </style>
</head>
<body>

<div class="header">College Management System</div>

<center>
<%
  String userType = request.getParameter("t1");
  String userName = request.getParameter("t2");
  String password = request.getParameter("t3");

  Connection con = null;
  PreparedStatement pst = null;
  ResultSet rs = null;
  boolean loginSuccess = false;

  try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

    if ("Admin".equalsIgnoreCase(userType)) {
      if ("Admin".equals(userName) && "Admin".equals(password)) {
        loginSuccess = true;
        response.sendRedirect("AdminPage.jsp");
        return;
      }

    } else if ("Staff".equalsIgnoreCase(userType)) {
      pst = con.prepareStatement("SELECT * FROM staff WHERE sid = ? AND status = 'Active'");
      pst.setString(1, userName);
      rs = pst.executeQuery();

      if (rs.next() && userName.equals(password)) {
        PreparedStatement updateStatus = con.prepareStatement("UPDATE staff SET login_status = 'Logged in' WHERE sid = ?");
        updateStatus.setString(1, userName);
        updateStatus.executeUpdate();

        loginSuccess = true;
        response.sendRedirect("Staff-Page/StaffPage.jsp");
        return;
      }

    } else if ("Student".equalsIgnoreCase(userType)) {
      pst = con.prepareStatement("SELECT * FROM student WHERE stid = ? AND status = 'Active'");
      pst.setString(1, userName);
      rs = pst.executeQuery();

      if (rs.next() && userName.equals(password)) {
        loginSuccess = true;
        session.setAttribute("stid", userName);
        RequestDispatcher rd = request.getRequestDispatcher("StudentPage.jsp");
        rd.forward(request, response);
        return;
      }
    }

    if (!loginSuccess) {
%>
      <div class="message-box">
        <h2 class="error-text">Invalid Credentials or Inactive Account</h2>
        <a href="index.jsp" class="back-link">← Go Back to Login</a>
      </div>
<%
    }
  } catch (Exception e) {
%>
    <div class="message-box">
      <h2 class="error-text">Internal Server Error: <%= e.getMessage() %></h2>
      <a href="index.jsp" class="back-link">← Go Back to Login</a>
    </div>
<%
  } finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (pst != null) pst.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
  }
%>
</center>

</body>
</html>
