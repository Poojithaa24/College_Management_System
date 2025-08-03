<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String) session.getAttribute("stid");
    if (stid == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    String name = "";
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");
        PreparedStatement ps = con.prepareStatement("SELECT stname FROM student WHERE stid = ?");
        ps.setString(1, stid);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("stname");
        }
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        name = "Error fetching name";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Bonafide Request</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef3f7;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            width: 400px;
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        label {
            display: block;
            margin: 10px 0 5px;
        }
        input[type=text], textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        input[readonly] {
            background-color: #f5f5f5;
            color: #555;
        }
        input[type=submit] {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            background-color: #34495e;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Bonafide Certificate Request</h2>
        <form action="submitBonafide.jsp" method="post">
            <label>Student ID:</label>
            <input type="text" name="stid" value="<%= stid %>" readonly>

            <label>Name:</label>
            <input type="text" name="name" value="<%= name %>" readonly>

            <label>Class:</label>
            <input type="text" name="class" required>

            <label>Year:</label>
            <input type="text" name="year" required>

            <label>Reason:</label>
            <textarea name="reason" rows="3" required></textarea>

            <input type="submit" value="Submit Request">
        </form>
    </div>
</body>
</html>
