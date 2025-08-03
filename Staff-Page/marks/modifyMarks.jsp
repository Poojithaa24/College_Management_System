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
      background: #ffffff;
      padding: 40px 50px;
      border-radius: 15px;
      box-shadow: 0 12px 28px rgba(44, 62, 80, 0.15);
      width: 420px;
      max-width: 90vw;
      text-align: center;
      user-select: none;
    }

    h2 {
      margin-bottom: 30px;
      font-weight: 700;
      font-size: 2rem;
      color: #1a2b47;
      letter-spacing: 0.05em;
    }

    form {
      margin-top: 20px;
    }

    label, select, input[type="submit"] {
      display: block;
      width: 100%;
      font-size: 1rem;
      font-weight: 600;
      margin-top: 20px;
    }

    select {
      padding: 12px 15px;
      border: 2px solid #ccc;
      border-radius: 10px;
      background-color: #f9fbff;
      color: #2c3e50;
      transition: border-color 0.3s ease, box-shadow 0.3s ease;
      cursor: pointer;
    }

    select:focus {
      border-color: #1a2b47;
      box-shadow: 0 0 8px rgba(26, 43, 71, 0.25);
      outline: none;
      background-color: #fff;
    }

    input[type="submit"] {
      margin-top: 30px;
      padding: 14px 0;
      border: none;
      border-radius: 12px;
      background-color: #1a2b47;
      color: #f5faff;
      font-weight: 700;
      cursor: pointer;
      letter-spacing: 0.08em;
      transition: background-color 0.3s ease, box-shadow 0.3s ease;
      user-select: none;
    }

    input[type="submit"]:hover {
      background-color: #0f1a2d;
      box-shadow: 0 5px 15px rgba(15, 26, 45, 0.4);
    }

    p.no-data, p.error-message {
      margin-top: 25px;
      font-weight: 600;
      font-size: 1rem;
      color: #e67e22;
      user-select: none;
    }

    p.error-message {
      color: #e74c3c;
    }

    /* Accessibility improvements */
    select:invalid {
      color: #999;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Select Class and Student to modify marks</h2>

    <form method="get" action="modifyMarks.jsp">
      <label for="classSelect">Select Class:</label>
      <select id="classSelect" name="class" onchange="this.form.submit()" required>
        <option value="" disabled <%= (request.getParameter("class") == null) ? "selected" : "" %>>--Select Class--</option>
        <option value="AI-A" <%= "AI-A".equals(request.getParameter("class")) ? "selected" : "" %>>AI-A</option>
        <option value="AI-B" <%= "AI-B".equals(request.getParameter("class")) ? "selected" : "" %>>AI-B</option>
        <!-- Add other classes here -->
      </select>
      <noscript><input type="submit" value="Show Students"></noscript>
    </form>
<%
    String selectedClass = request.getParameter("class");

    if (selectedClass != null && !selectedClass.trim().isEmpty()) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

            // Query only students who have marks entered for the selected class
            String sql = "SELECT s.stid, s.stname " +
                         "FROM student s JOIN marks m ON s.stid = m.stid " +
                         "WHERE s.stclass = ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, selectedClass);
            rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) { // no data
%>
                <p class="no-data">No students with marks found for class <%= selectedClass %>.</p>
<%
            } else {
%>
                <form action="modifyMarks1.jsp" method="get">
                    <input type="hidden" name="class" value="<%= selectedClass %>">
                    <label for="studentSelect">Select Student:</label>
                    <select id="studentSelect" name="studentId" required>
                        <option value="" disabled selected>--Select Student--</option>
<%
                while (rs.next()) {
                    String stid = rs.getString("stid");
                    String stname = rs.getString("stname");
%>
                        <option value="<%= stid %>"><%= stname %> (ID: <%= stid %>)</option>
<%
                }
%>
                    </select>
                    <input type="submit" value="Modify Marks">
                </form>
<%
            }
        } catch (Exception e) {
%>
          <p class="error-message">Error: <%= e.getMessage() %></p>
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
