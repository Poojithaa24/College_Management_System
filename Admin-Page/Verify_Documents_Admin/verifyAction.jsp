<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String idStr = request.getParameter("id");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Verify Request</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 40px;
            background-color: #f0f4f8;
            color: #333;
        }

        .card {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            max-width: 500px;
            margin: auto;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
        }

        .detail {
            margin-bottom: 15px;
        }

        .buttons {
            text-align: center;
            margin-top: 25px;
        }

        .buttons form {
            display: inline;
        }

        button {
            padding: 10px 18px;
            font-size: 1rem;
            margin: 0 10px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .accept {
            background-color: #2ecc71;
            color: white;
        }

        .reject {
            background-color: #e74c3c;
            color: white;
        }

        .disabled {
            background-color: #bdc3c7;
            cursor: not-allowed;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #3498db;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="card">
    <%
        if (idStr == null || idStr.trim().isEmpty()) {
    %>
        <p class="detail">Invalid request ID. <a href="verifyDocuments.jsp" class="back-link">Go Back</a></p>
    <%
        } else {
            int id = Integer.parseInt(idStr);

            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

                if ("POST".equalsIgnoreCase(request.getMethod())) {
                    String action = request.getParameter("action");
                    String newStatus = action.equals("accept") ? "Accepted" : "Rejected";

                    PreparedStatement updatePs = con.prepareStatement("UPDATE bonafide_requests SET status = ? WHERE id = ?");
                    updatePs.setString(1, newStatus);
                    updatePs.setInt(2, id);
                    updatePs.executeUpdate();
                    updatePs.close();

                    out.println("<p class='detail'>Request has been <strong>" + newStatus + "</strong>.</p>");
                    con.close();
                    return;
                }

                PreparedStatement ps = con.prepareStatement("SELECT * FROM bonafide_requests WHERE id = ?");
                ps.setInt(1, id);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String stid = rs.getString("stid");
                    String name = rs.getString("name");
                    String reason = rs.getString("reason");
                    String status = rs.getString("status");
    %>
                    <h2>Verify Request</h2>
                    <p class="detail"><strong>Student ID:</strong> <%= stid %></p>
                    <p class="detail"><strong>Name:</strong> <%= name %></p>
                    <p class="detail"><strong>Reason:</strong> <%= reason %></p>
                    <p class="detail"><strong>Status:</strong> <%= status %></p>

                    <div class="buttons">
                    <%
                        if ("Pending".equalsIgnoreCase(status)) {
                    %>
                        <form method="post">
                            <input type="hidden" name="action" value="accept">
                            <button class="accept" type="submit">Accept</button>
                        </form>
                        <form method="post">
                            <input type="hidden" name="action" value="reject">
                            <button class="reject" type="submit">Reject</button>
                        </form>
                    <%
                        } else {
                    %>
                        <p class="detail">This request has already been <strong><%= status %></strong>.</p>
                    <%
                        }
                    %>
                    </div>
    <%
                } else {
                    out.println("<p class='detail'>Request not found.</p>");
                }

                rs.close();
                ps.close();
                con.close();
            } catch (Exception e) {
                out.println("<p class='detail'>Error: " + e.getMessage() + "</p>");
            }
        }
    %>
    <a href="verifyDocuments.jsp" class="back-link">Back to All Requests</a>
    </div>
</body>
</html>
