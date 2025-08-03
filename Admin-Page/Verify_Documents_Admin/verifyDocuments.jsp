<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Verify Bonafide Requests</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            padding: 40px;
            color: #333;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }

        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background-color: #3498db;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        a.btn {
            padding: 6px 12px;
            background-color: #2ecc71;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        a.btn:hover {
            background-color: #27ae60;
        }
    </style>
</head>
<body>
    <h2>Student Bonafide Requests</h2>
    <table>
        <tr>
            <th>Request ID</th>
            <th>Student ID</th>
            <th>Name</th>
            <th>Reason</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
    <%
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

            PreparedStatement ps = con.prepareStatement("SELECT id, stid, name, reason, status FROM bonafide_requests");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String stid = rs.getString("stid");
                String name = rs.getString("name");
                String reason = rs.getString("reason");
                String status = rs.getString("status");
    %>
        <tr>
            <td><%= id %></td>
            <td><%= stid %></td>
            <td><%= name %></td>
            <td><%= reason %></td>
            <td><%= status %></td>
            <td><a class="btn" href="verifyAction.jsp?id=<%= id %>">View</a></td>
        </tr>
    <%
            }
            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
        }
    %>
    </table>
</body>
</html>
