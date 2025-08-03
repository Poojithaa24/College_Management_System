<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String) session.getAttribute("stid");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Select Request</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: 'Roboto', sans-serif;
            background: #f3f6f9;
            color: #34495e;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        h2 {
            margin-bottom: 20px;
            font-weight: 700;
            font-size: 2rem;
        }

        form {
            background: white;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 8px 18px rgba(0, 0, 0, 0.08);
            width: 320px;
            display: flex;
            flex-direction: column;
            align-items: stretch;
        }

        select {
            padding: 12px 15px;
            font-size: 1rem;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin-bottom: 25px;
            color: #34495e;
            background-color: #fff;
            transition: border-color 0.3s ease;
            cursor: pointer;
        }
        select:focus {
            border-color: #4a90e2;
            outline: none;
        }

        button {
            padding: 12px;
            font-size: 1rem;
            background-color: #4a90e2;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }
        button:hover {
            background-color: #357abd;
        }
    </style>
</head>
<body>
    <h2>Select Request</h2>
    <form action="deleteDocument1.jsp" method="get">
        <select name="requestId" required>
            <option value="" disabled selected>-- Select Request --</option>
            <%
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");
                    PreparedStatement ps = con.prepareStatement(
                        "SELECT id, reason FROM bonafide_requests WHERE stid = ?");
                    ps.setString(1, stid);
                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
                        int requestId = rs.getInt("id");
                        String reason = rs.getString("reason");
            %>
                        <option value="<%=requestId%>"><%=reason%></option>
            <%
                    }
                    rs.close();
                    ps.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<option disabled>Error loading requests</option>");
                }
            %>
        </select>
        <button type="submit">View Request</button>
    </form>
</body>
</html>
