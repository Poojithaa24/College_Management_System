<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String)session.getAttribute("stid");
%>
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
        }

        .container {
            width: 100%;
            display: flex;
            justify-content: center;
            padding-top: 50px; /* padding to show heading clearly */
        }

        .card {
            background-color: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
            width: 40%; /* Now clearly takes 75% of page */
        }

        h2 {
            text-align: center;
            margin-bottom: 24px;
            color: #1e3a5f;
            font-size: 28px;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            font-weight: 600;
            font-size: 15px;
            margin-bottom: 5px;
            margin-top: 18px;
        }

        input[type="text"] {
            padding: 10px 12px;
            border-radius: 6px;
            border: 1px solid #cfdce5;
            background-color: #f5faff;
            font-size: 15px;
            color: #2c3e50;
        }

        input[type="date"] {
            padding: 10px 12px;
            border-radius: 6px;
            border: 1px solid #cfdce5;
            background-color: #f5faff;
            font-size: 15px;
            color: #2c3e50;
        }

        input[type="submit"] {
            margin-top: 30px;
            padding: 12px;
            border: none;
            border-radius: 6px;
            background-color: #2c3e50;
            color: #f5faff;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .error {
            color: red;
            text-align: center;
            font-size: 14px;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <%
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

                PreparedStatement pst = con.prepareStatement(
            "SELECT s.stname, f.* FROM student s JOIN fees f ON s.stid = f.stno WHERE f.stno = ?");
            pst.setString(1, stid);
            ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    String s2 = rs.getString("stname");
                    String s3 = rs.getString("fee");
                    String s4 = rs.getString("paid");
                    String s5 = rs.getString("rem");
                    String s6 = rs.getString("status");
            %>
            <form action="payFee.jsp" method="get">
                <h2>Fee Details</h2>

                <label>Student ID:</label>
                <input type='text' value='<%= stid %>' readonly name="u1">

                <label>Name:</label>
                <input type='text' value='<%= s2 %>' readonly >

                <label>Fees:</label>
                <input type='text' value='<%= s3 %>' readonly >

                <label>Paid:</label>
                <input type='text' value='<%= s4 %>' readonly >

                <label>Remaining:</label>
                <input type='text' value='<%= s5 %>' readonly >

                <label>Status:</label>
                <input type='text' value='<%= s6 %>' readonly >

                <input type="submit" name="b1" value="Pay Fees">
            </form>
            <%
                }
                else {
                    out.println("<div class='error'>No fee found with given ID</div>");
                }

                rs.close();
                con.close();
            } catch (Exception e) {
                out.println("<div class='error'>Error: " + e.getMessage() + "</div>");
            }
            %>
        </div>
    </div>
</body>
</html>
