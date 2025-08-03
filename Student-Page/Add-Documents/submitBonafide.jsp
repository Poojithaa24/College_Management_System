<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String) session.getAttribute("stid");
    if (stid == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    String name = request.getParameter("name");
    String className = request.getParameter("class");
    String year = request.getParameter("year");
    String reason = request.getParameter("reason");

    String message = "";
    String color = "green";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT NVL(MAX(id), 0) + 1 FROM bonafide_requests");
        int newId = 1;
        if (rs.next()) newId = rs.getInt(1);
        rs.close();

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO bonafide_requests (id, stid, name, class, year, reason) VALUES (?, ?, ?, ?, ?, ?)"
        );
        ps.setInt(1, newId);
        ps.setString(2, stid);
        ps.setString(3, name);
        ps.setString(4, className);
        ps.setString(5, year);
        ps.setString(6, reason);

        int rows = ps.executeUpdate();
        ps.close();
        con.close();

        if (rows > 0) {
            message = "Bonafide request submitted successfully!";
        } else {
            message = "Failed to submit bonafide request.";
            color = "red";
        }
    } catch (Exception e) {
        message = "Error: " + e.getMessage();
        color = "red";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Bonafide Request Status</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef3f7;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .message-box {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            width: 400px;
            text-align: center;
        }
        .message-box h2 {
            color: <%= color %>;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            background-color: #34495e;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
        }
    </style>
</head>
<body>
    <div class="message-box">
        <h2><%= message %></h2>
        <a href="../studentwelcome.jsp">Back to Home</a>
    </div>
</body>
</html>
