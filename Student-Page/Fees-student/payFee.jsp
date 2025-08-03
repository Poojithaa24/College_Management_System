<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String stid = (String) session.getAttribute("stid");
    String errorMsg = null;
    String successMsg = null;

    if (stid == null || stid.trim().equals("")) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    int fee = 0, paid = 0, rem = 0;
    String status = "";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

        // Fetch current fee details
        PreparedStatement ps1 = con.prepareStatement("SELECT fee, paid, rem, status FROM fees WHERE stno = ?");
        ps1.setString(1, stid);
        ResultSet rs = ps1.executeQuery();

        if (rs.next()) {
            fee = Integer.parseInt(rs.getString("fee"));
            paid = Integer.parseInt(rs.getString("paid"));
            rem = Integer.parseInt(rs.getString("rem"));
            status = rs.getString("status");
        } else {
            errorMsg = "No fee record found for student ID: " + stid;
        }

        rs.close();
        ps1.close();

        // If form submitted and not fully paid
        String amountStr = request.getParameter("u3");
        if (amountStr != null && rem > 0 && errorMsg == null) {
            try {
                int payAmount = Integer.parseInt(amountStr);

                if (payAmount <= 0) {
                    errorMsg = "Amount must be greater than zero.";
                } else if (payAmount > rem) {
                    errorMsg = "Amount exceeds remaining fee (" + rem + ").";
                } else {
                    int newPaid = paid + payAmount;
                    int newRem = rem - payAmount;
                    String newStatus = (newRem == 0) ? "Paid" : "Partially Paid";

                    // Update the database
                    PreparedStatement ps2 = con.prepareStatement(
                        "UPDATE fees SET paid = ?, rem = ?, status = ? WHERE stno = ?"
                    );
                    ps2.setString(1, String.valueOf(newPaid));
                    ps2.setString(2, String.valueOf(newRem));
                    ps2.setString(3, newStatus);
                    ps2.setString(4, stid);

                    int rows = ps2.executeUpdate();
                    if (rows > 0) {
                        successMsg = "Payment of " + payAmount + " successful! Remaining fee: " + newRem;
                        paid = newPaid;
                        rem = newRem;
                        status = newStatus;
                    } else {
                        errorMsg = "Failed to update fee record.";
                    }

                    ps2.close();
                }
            } catch (NumberFormatException e) {
                errorMsg = "Enter a valid numeric amount.";
            }
        }

        con.close();
    } catch (Exception e) {
        errorMsg = "Database error: " + e.getMessage();
    }
%>

<html>
<head>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background-color: #f5faff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-box {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
            width: 400px;
            text-align: center;
        }

        input[type="text"] {
            width: 80%;
            padding: 8px;
            margin-top: 10px;
            font-size: 16px;
        }

        input[type="submit"] {
            margin-top: 15px;
            padding: 10px 20px;
            font-size: 16px;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .error {
            color: red;
            margin-top: 15px;
        }

        .success {
            color: green;
            margin-top: 15px;
        }

        h3 {
            margin-bottom: 10px;
        }

        .detail {
            margin: 5px 0;
            font-weight: 500;
        }
    </style>
</head>
<body>
    <div class="form-box">
        <h3>Fee Payment</h3>
        <div class="detail">Total Fee: <%= fee %></div>
        <div class="detail">Paid: <%= paid %></div>
        <div class="detail">Remaining: <%= rem %></div>

        <% if ("Paid".equalsIgnoreCase(status)) { %>
            <div class="success">Fee paid. No balance remaining.</div>
        <% } else { %>
            <form method="post" action="">
                <label>Enter amount to pay:</label><br>
                <input type="text" name="u3" required><br>
                <input type="submit" value="Pay">
            </form>
        <% } %>

        <% if (errorMsg != null) { %>
            <div class="error"><%= errorMsg %></div>
        <% } %>

        <% if (successMsg != null) { %>
            <div class="success"><%= successMsg %></div>
        <% } %>
    </div>
</body>
</html>
