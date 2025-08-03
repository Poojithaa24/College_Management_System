<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Select Student ID</title>
  <style>
    /* Base styles */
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

    /* Container for the form */
    .container {
      background: white;
      padding: 30px 40px;
      border-radius: 14px;
      box-shadow: 0 10px 25px rgba(44, 62, 80, 0.1);
      max-width: 400px;
      width: 100%;
      text-align: center;
    }

    /* Form label */
    label {
      display: block;
      font-weight: 600;
      margin-bottom: 12px;
      font-size: 1.3rem;
      user-select: none;
    }

    /* Select dropdown */
    select {
      width: 100%;
      padding: 10px 14px;
      border: 2px solid #2c3e50;
      border-radius: 8px;
      font-size: 1rem;
      background-color: #f5faff;
      color: #2c3e50;
      cursor: pointer;
      transition: border-color 0.3s ease;
      outline: none;
      margin-bottom: 20px;
    }
    select:focus {
      border-color: #1a2738;
      box-shadow: 0 0 6px rgba(44, 62, 80, 0.25);
    }

    /* Submit button */
    input[type="submit"] {
      background-color: #2c3e50;
      color: #f5faff;
      padding: 12px 30px;
      font-size: 1.1rem;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      font-weight: 700;
      transition: background-color 0.3s ease;
      user-select: none;
    }
    input[type="submit"]:hover {
      background-color: #1a2738;
    }

  </style>
</head>
<body>
  <div class="container">
    <form action="modifyStudent1.jsp" method="get">
      <label for="t1">Select Student ID:</label>
      <select name="t1" id="t1" required>
        <option value="" disabled selected>-- Student ID --</option>
        <%
          try {
              Class.forName("oracle.jdbc.driver.OracleDriver");
              Connection con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");

              String sql = "SELECT stid FROM Student WHERE status = 'Active'"; 
              Statement stmt = con.createStatement();
              ResultSet rs = stmt.executeQuery(sql);

              while (rs.next()) {
                  String sid = rs.getString("stid");
                  out.println("<option value='" + sid + "'>" + sid + "</option>");
              }

              rs.close();
              stmt.close();
              con.close();
          } catch (Exception e) {
              out.println("<option disabled>Error: " + e.getMessage() + "</option>");
          }
        %>
      </select>
      <input type="submit" name="b1" value="Show" />
    </form>
  </div>
</body>
</html>
