<%@ page import="java.sql.*" %>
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
            background-color: white;
            padding: 40px 50px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            text-align: center;
            max-width: 600px;
            width: 90%;
        }

        h1 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        p {
            font-size: 1.1rem;
            margin-top: 10px;
        }

        .success {
            color: #27ae60;
            font-weight: bold;
        }

        .error {
            color: #e74c3c;
            font-weight: bold;
        }

        a.button {
            margin-top: 20px;
            display: inline-block;
            padding: 10px 25px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        a.button:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>

<div class="container">
<%
    String date = request.getParameter("date");
    String className = request.getParameter("class");
    String[] rollNos = request.getParameterValues("rollno_list");

    Connection con = null;
    PreparedStatement ps = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        String insertQuery = "INSERT INTO attendance(student_id, class, att_date, status) VALUES (?, ?, ?, ?)";
        ps = con.prepareStatement(insertQuery);

        for (String roll : rollNos) {
            String status = request.getParameter("status_" + roll);
            ps.setString(1, roll);
            ps.setString(2, className);
            ps.setDate(3, java.sql.Date.valueOf(date));
            ps.setString(4, status);
            ps.executeUpdate();
        }

%>
    <h1>Attendance Submission</h1>
    <p class="success">Attendance recorded successfully!</p>
    <a class="button" href="addAttendance.jsp"> Mark Another Class</a>
<%
    } catch (Exception e) {
        e.printStackTrace();
%>
    <h1>Attendance Submission</h1>
    <p class="error"> Error: <%= e.getMessage() %></p>
    <a class="button" href="addAttendance.jsp">Try Again</a>
<%
    } finally {
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (con != null) try { con.close(); } catch (SQLException e) {}
    }
%>
</div>

</body>
</html>
