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
            flex-direction: column;
            align-items: center;
            padding: 20px;
        }

        form {
            background: white;
            padding: 30px 40px;
            margin: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.05);
            width: 90%;
            max-width: 800px;
        }

        h2 {
            margin-bottom: 20px;
            text-align: center;
        }

        label {
            display: block;
            margin: 10px 0;
            font-size: 1rem;
        }

        select, input[type="date"] {
            padding: 8px;
            font-size: 1rem;
            border: 1px solid #ccc;
            border-radius: 6px;
            width: 100%;
            max-width: 300px;
            margin-top: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #eaf4fb;
        }

        tr:nth-child(even) {
            background-color: #fdfefe;
        }

        tr:hover {
            background-color: #f1f9ff;
        }

        button {
            margin-top: 20px;
            padding: 10px 25px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>

<!-- Form 1: Class Selection -->
<form method="get" action="addAttendance.jsp">
    <h2>Select Class to Mark Attendance</h2>
    <label>Class:
        <select name="class" required>
            <option disabled selected value>-- Select Class --</option>
            <option value="AI-A" <%= "AI-A".equals(request.getParameter("class")) ? "selected" : "" %>>AI-A</option>
            <option value="AI-B" <%= "AI-B".equals(request.getParameter("class")) ? "selected" : "" %>>AI-B</option>
        </select>
    </label>
    <button type="submit">Load Students</button>
</form>

<%
    String selectedClass = request.getParameter("class");
    if (selectedClass != null) {
%>

<!-- Form 2: Attendance Marking -->
<form action="addAttendance1.jsp" method="post">
    <input type="hidden" name="class" value="<%= selectedClass %>">
    <label>Date: <input type="date" name="date" required></label>

    <table>
        <tr>
            <th>Roll No</th>
            <th>Name</th>
            <th>Present/Absent</th>
        </tr>
        <%
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");
                stmt = con.createStatement();
                String query = "SELECT stid, stname FROM student WHERE stclass='" + selectedClass + "'";
                rs = stmt.executeQuery(query);

                while (rs.next()) {
                    String rollNo = rs.getString("stid");
                    String name = rs.getString("stname");
        %>
        <tr>
            <td><%= rollNo %></td>
            <td><%= name %></td>
            <td>
                <label><input type="radio" name="status_<%= rollNo %>" value="Present" checked> Present</label>
                <label><input type="radio" name="status_<%= rollNo %>" value="Absent"> Absent</label>
                <input type="hidden" name="rollno_list" value="<%= rollNo %>">
            </td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='3'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) try { rs.close(); } catch (SQLException e) {}
                if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
                if (con != null) try { con.close(); } catch (SQLException e) {}
            }
        %>
    </table>
    <button type="submit">Submit Attendance</button>
</form>
<% } %>

</body>
</html>
