<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String) session.getAttribute("stid");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Document Submission</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: 'Roboto', sans-serif;
            background: #f3f6f9;
            color: #34495e;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background: white;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 18px rgba(0, 0, 0, 0.08);
            width: 500px;
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            font-size: 14px;
        }

        th {
            background-color: #34495e;
            color: white;
        }

        .no-data {
            margin-top: 20px;
            font-size: 16px;
            color: #888;
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>View Requests</h2>
        <%
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

            PreparedStatement ps = con.prepareStatement(
                "SELECT stid, name, reason, status FROM bonafide_requests WHERE stid = ?");
            ps.setString(1, stid);
            ResultSet rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
                // No documents found
        %>
                <div class="no-data">No documents uploaded yet.</div>
        <%
            } else {
                out.println("<table>");
                out.println("<tr><th>Student ID</th><th>Name</th><th>Reason</th><th>Status</th></tr>");
                while (rs.next()) {
                    String Id = rs.getString("stid");
                    String name = rs.getString("name");
                    String reason = rs.getString("reason");
                    String status = rs.getString("status");

                    out.println("<tr>");
                    out.println("<td>" + Id + "</td>");
                    out.println("<td>" + name + "</td>");
                    out.println("<td>" + reason + "</td>");
                    out.println("<td>" + status + "</td>");
                    out.println("</tr>");
                }
                out.println("</table>");
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
        %>
    </div>
</body>
</html>
