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
                String s1 = request.getParameter("studentId");
                if (s1 == null || s1.trim().isEmpty()) {
            %>
                <div class="error">Student ID is missing.</div>
            <%
                } else {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

                    String sql = "SELECT m.stid, s.stname, m.stclass, m.sub1, m.sub2, m.sub3 " +
                                 "FROM marks m JOIN student s ON m.stid = s.stid WHERE m.stid = ?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, s1.trim());
                    ResultSet rs = ps.executeQuery();

                    if (rs.next()) {
                        String stid = rs.getString("stid");
                        String stname = rs.getString("stname"); // student's name
                        String stclass = rs.getString("stclass");
                        int sub1 = rs.getInt("sub1");
                        int sub2 = rs.getInt("sub2");
                        int sub3 = rs.getInt("sub3");
            %>
                        <form action="updateMarks.jsp" method="get">
                            <h2>Marks of the student</h2>

                            <label>Student ID:</label>
                            <input type='text' value='<%= stid %>' readonly name="u1">

                            <label>Student Name:</label>
                            <input type='text' value='<%= stname %>' readonly>

                            <label>Class:</label>
                            <input type='text' value='<%= stclass %>' name="u2" readonly>

                            <label>Subject 1 marks:</label>
                            <input type='text' value='<%= sub1 %>' name="u3">

                            <label>Subject 2 marks:</label>
                            <input type='text' value='<%= sub2 %>' name="u4">

                            <label>Subject 3 marks:</label>
                            <input type='text' value='<%= sub3 %>' name="u5">

                            <input type="submit" name="b1" value="Update">
                        </form>
            <%
                    } else {
            %>
                        <div class="error">No marks found for Student ID <%= s1 %>.</div>
            <%
                    }
                    rs.close();
                    ps.close();
                    con.close();
                }
            } catch (Exception e) {
                out.println("<div class='error'>Error: " + e.getMessage() + "</div>");
            }
            %>
        </div>
    </div>
</body>
</html>
