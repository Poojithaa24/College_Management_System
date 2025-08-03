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
                String s1 = request.getParameter("t1");
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection(
                    "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

                ResultSet rs = con.createStatement().executeQuery("SELECT * FROM staff WHERE sid='" + s1 + "'");

                while (rs.next()) {
                    String s2 = rs.getString(2);
                    String s3 = rs.getString(3);
                    String s4 = rs.getString(4);
                    String s5 = rs.getString(5);
                    String s6 = rs.getString(6);
                    String s7 = rs.getString(7);
                    String s8 = rs.getString(8);
            %>
            <form action="updateStaff.jsp" method="get">
                <h2>Staff Details</h2>

                <label>Staff ID:</label>
                <input type='text' value='<%= s1 %>' readonly name="u1">

                <label>Name:</label>
                <input type='text' value='<%= s2 %>' name="u2">

                <label>Email:</label>
                <input type='text' value='<%= s3 %>' name="u3">

                <label>Phone Number:</label>
                <input type='text' value='<%= s4 %>' name="u4">

                <label>Photo:</label>
                <input type='text' value='<%= s5 %>' name="u5">

                <label>Date of Birth:</label>
                <input type='date' value='<%= s6 %>' name="u6">

                <label>Gender:</label>
                <input type='text' value='<%= s7 %>' name="u7">

                <label>Joining Date:</label>
                <input type='text' value='<%= s8 %>' name="u8" readonly>

                <input type="submit" name="b1" value="Update">
            </form>
            <%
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
