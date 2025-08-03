<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String) session.getAttribute("stid");
    String requestId = request.getParameter("requestId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>View Bonafide Request</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8;
            color: #34495e;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 50px;
        }

        h2 {
            margin-bottom: 25px;
            font-size: 2rem;
            color: #2c3e50;
        }

        .card {
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 30px 40px;
            width: 400px;
            max-width: 90%;
        }

        .detail {
            margin-bottom: 15px;
            font-size: 1rem;
        }

        .detail strong {
            display: inline-block;
            width: 130px;
            color: #2c3e50;
        }

        .message {
            padding: 10px 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: bold;
            text-align: center;
        }

        .message.success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        form {
            text-align: center;
            margin-top: 20px;
        }

        button {
            padding: 10px 20px;
            font-size: 1rem;
            background-color: #e74c3c;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #c0392b;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #3498db;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <h2>Document Details</h2>

    <div class="card">
    <%
        if (requestId == null || requestId.trim().isEmpty()) {
    %>
        <p class="message error">No document selected. <a href='selectDocument.jsp' class="back-link">Go back</a></p>
    <%
        } else {
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

                if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("deleteBtn") != null) {
                    PreparedStatement psDel = con.prepareStatement(
                        "DELETE FROM bonafide_requests WHERE stid = ? AND id = ?");
                    psDel.setString(1, stid);
                    psDel.setInt(2, Integer.parseInt(requestId));
                    int deleted = psDel.executeUpdate();
                    if (deleted > 0) {
    %>
                        <p class="message success">Request deleted successfully.</p>
    <%
                    } else {
    %>
                        <p class="message error">Failed to delete the request.</p>
    <%
                    }
                    psDel.close();
                    con.close();
                    return;
                }

                PreparedStatement ps = con.prepareStatement(
                    "SELECT stid, name, reason, status FROM bonafide_requests WHERE stid = ? AND id = ?");
                ps.setString(1, stid);
                ps.setInt(2, Integer.parseInt(requestId));
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
    %>
                    <p class="detail"><strong>Student Id:</strong> <%= rs.getString("stid") %></p>
                    <p class="detail"><strong>Name:</strong> <%= rs.getString("name") %></p>
                    <p class="detail"><strong>Reason:</strong> <%= rs.getString("reason") %></p>
                    <p class="detail"><strong>Status:</strong> <%= rs.getString("status") %></p>

                    <form method="post">
                        <input type="hidden" name="requestId" value="<%= requestId %>">
                        <button type="submit" name="deleteBtn">Delete Request</button>
                    </form>
    <%
                } else {
    %>
                    <p class="message error">Request not found. <a href='Documents.jsp' class="back-link">Go back</a></p>
    <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch (Exception e) {
    %>
                <p class="message error">Error: <%= e.getMessage() %></p>
    <%
            }
        }
    %>
    </div>

    <a href="Documents.jsp" class="back-link">Back to Document Selection</a>
</body>
</html>
