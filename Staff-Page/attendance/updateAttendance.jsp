<%@ page import="java.sql.*" %>
<html>
<head>
    <style>
        body, html {
            margin: 0; padding: 0; height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5faff; color: #2c3e50;
            display: flex; justify-content: center; align-items: center;
        }
        .container {
            background: white; padding: 30px 40px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(44, 62, 80, 0.1);
            max-width: 450px; width: 100%; text-align: center;
        }
        h2 { margin-bottom: 20px; font-weight: 700; font-size: 1.8rem; }
        .success {
            background-color: #d4edda; color: #155724;
            border: 1.5px solid #c3e6cb; padding: 15px 20px; border-radius: 8px;
            font-weight: 600; box-shadow: 0 3px 6px rgba(21, 87, 36, 0.3);
            margin-top: 15px; user-select: none;
        }
        .error {
            background-color: #f8d7da; color: #721c24;
            border: 1.5px solid #f5c6cb; padding: 15px 20px; border-radius: 8px;
            font-weight: 600; box-shadow: 0 3px 6px rgba(114, 28, 36, 0.3);
            margin-top: 15px; user-select: none;
            white-space: pre-wrap;
            text-align: left;
        }
    </style>
</head>
<body>
<div class="container">
<%

    int rowsUpdated = 0;
    Connection con = null;
    PreparedStatement ps = null;

    try {
        String date = request.getParameter("date");
        String className = request.getParameter("class");
        String[] rollNos = request.getParameterValues("rollno_list");


        if (rollNos == null || rollNos.length == 0) {
%>
            <div class="error">No roll numbers received! Please submit the form correctly.</div>
<%
        } else {

            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Use your normal user here, NOT sys as sysdba
            con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

            String sql = "UPDATE attendance SET status = ? WHERE student_id = ? AND class = ? AND att_date = TO_DATE(?, 'YYYY-MM-DD')";
            ps = con.prepareStatement(sql);

            for (String roll : rollNos) {
                String status = request.getParameter("status_" + roll);


                if (status == null) {
%>
                    <div class="error">Status not received for roll number: <%= roll %></div>
<%
                    continue;
                }
                ps.setString(1, status);
                ps.setString(2, roll);
                ps.setString(3, className);
                ps.setString(4, date);

                int updated = ps.executeUpdate();
                rowsUpdated += updated;
            }
            con.commit();

            if (rowsUpdated > 0) {
%>
                <div class="success">Attendance updated successfully for class <%= className %> on <%= date %></div>
<%
            } else {
%>
                <div class="error">No records updated. Please check if data exists for class <%= className %> on <%= date %>.</div>
<%
            }
        }
    } catch (Exception e) {
%>
        <div class="error">Error: <%= e.getMessage() %><br/><pre><%= e.getClass().getName() %></pre></div>
<%
        e.printStackTrace(new java.io.PrintWriter(out));
    } finally {
        if (ps != null) try { ps.close(); } catch (SQLException e) {}
        if (con != null) try { con.close(); } catch (SQLException e) {}
    }
%>
</div>
</body>
</html>
