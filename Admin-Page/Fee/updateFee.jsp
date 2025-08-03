<%@ page import="java.sql.*" %>
<html>
<head>
    <style>
        /* Body & HTML base styles */
        body, html {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5faff;
            color: #2c3e50;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Card container */
        .container {
            background: white;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(44, 62, 80, 0.1);
            max-width: 450px;
            width: 100%;
            text-align: center;
        }

        /* Heading style */
        h2 {
            margin-bottom: 20px;
            font-weight: 700;
            font-size: 1.8rem;
        }

        /* Success message */
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1.5px solid #c3e6cb;
            padding: 15px 20px;
            border-radius: 8px;
            font-weight: 600;
            box-shadow: 0 3px 6px rgba(21, 87, 36, 0.3);
            margin-top: 15px;
            user-select: none;
        }

        /* Error message */
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1.5px solid #f5c6cb;
            padding: 15px 20px;
            border-radius: 8px;
            font-weight: 600;
            box-shadow: 0 3px 6px rgba(114, 28, 36, 0.3);
            margin-top: 15px;
            user-select: none;
        }
    </style>
</head>
<body>
    <div class="container">
    <%
      try {
        int fees, paid, rem, r;
        String status;

        String s1 = request.getParameter("u1");
        String s2 = request.getParameter("u2");
        String s3 = request.getParameter("u3");
        String s4 = request.getParameter("u4");
        String s5 = request.getParameter("u5");
        String s6 = request.getParameter("u6");
 
        fees = Integer.parseInt(s3);
        paid = Integer.parseInt(s4);
        rem = Integer.parseInt(s5);
        r = fees - paid;
        if (r == 0) {
            status = "Paid";
        } else  {
            status = "Partially Paid";
        }
        
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        String sql = "UPDATE fees SET paid = ?, rem = ?, status = ? WHERE stno = ?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, s4);
        ps.setString(2, String.valueOf(r));
        ps.setString(3, status);
        ps.setString(4, s1);

        int rowsUpdated = ps.executeUpdate();

        if(rowsUpdated > 0) {
    %>
        <h2>Update Status</h2>
        <div class="success">Fees updated Successfully</div>
    <%
        } else {
    %>
        <h2>Update Status</h2>
        <div class="error">No student found with given ID</div>
    <%
        }

        ps.close();
        con.close();
      } catch (Exception e) {
    %>
        <h2>Update Status</h2>
        <div class="error">Error: <%= e.getMessage() %></div>
    <%
      }
    %>
    </div>
</body>
</html>
