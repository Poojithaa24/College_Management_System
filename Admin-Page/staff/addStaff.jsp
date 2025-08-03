<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Staff Registration</title>
  <style>
    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f5faff;
      color: #2c3e50;
    }

    .header {
    display: flex;
    align-items: center;
    justify-content: center;
    height: 70px;
    color: #2c3e50;
    font-weight: bold;
    font-size: 28px;
    margin-bottom: 10px; /* reduced from 30px */
    }


    .form-wrapper {
      background-color: #ffffff;
      border-radius: 12px;
      box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
      width: 400px;
      padding: 25px;
      margin: 0 auto;
    }

    table {
      width: 100%;
      font-size: 16px;
    }

    th {
      text-align: left;
      padding-bottom: 10px;
      vertical-align: top;
    }

    td {
      padding-bottom: 10px;
    }

    input[type="text"],
    input[type="email"],
    input[type="date"],
    input[type="file"],
    select {
      padding: 8px;
      width: 100%;
      border-radius: 5px;
      border: 1px solid #ccc;
      font-size: 16px;
      color: #2c3e50;
      box-sizing: border-box;
    }

    input[type="file"] {
      padding: 6px;
    }

    select {
      background-color: white;
    }

    input[type="submit"] {
      padding: 10px 25px;
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      margin-top: 15px;
      transition: background-color 0.3s;
    }

    input[type="button"]:hover {
      background-color: #2980b9;
    }
  </style>
</head>
<body>

  <div class="header">
    Staff Registration
  </div>

  <center>
    <% 
    int no = 0;
    try {
        
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:orcl", "sys as sysdba", "1234");
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("select max(Sid) from Staff");
        if(rs.next()) {
            no = Integer.parseInt(rs.getString(1))+1;
            }
        }
    catch (Exception e) {
        no = 10001;
    }
    session.setAttribute("no", String.valueOf(no));
    
    %>
    <div class="form-wrapper">
      <form action="addStaff1.jsp" method="get">
        <table>
          <tr>
            <th>Staff ID:</th>
            <td><input type="text" name="t1" value=<%=no%> disabled></td>
          </tr>
          <tr>
            <th>Staff Name:</th>
            <td><input type="text" name="t2" ></td>
          </tr>
          <tr>
            <th>Email:</th>
            <td><input type="email" name="t3" ></td>
          </tr>
          <tr>
            <th>Phone Number:</th>
            <td><input type="text" name="t4" ></td>
          </tr>
          <tr>
            <th>Photo:</th>
            <td><input type="file" name="t5" ></td>
          </tr>
          <tr>
            <th>Date of Birth:</th>
            <td><input type="date" name="t6" ></td>
          </tr>
          <tr>
            <th>Gender:</th>
            <td>
              <select name="t7" >
                <option value="">-- Select Gender --</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Others">Others</option>
              </select>
            </td>
          </tr>
          <tr>
            <th>Joining Date:</th>
            <%
            java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd-MM-yyyy");
            String str = sdf.format(new java.util.Date()).toString();

            session.setAttribute("date", str); // session variable
            %>
            <td><input type="text" value="<%=str%>" name="t8"  disabled></td>
          </tr>
        </table>
        <div style="text-align: center;">
          <input type="submit" value="Register" name="b1">
        </div>
      </form>
    </div>
  </center>

</body>
</html>
