<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Attendance Management - Card Grid</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@600&family=Roboto&display=swap');

    * {
      box-sizing: border-box;
    }

    body, html {
      margin: 0;
      padding: 0;
      height: 100vh;
      font-family: 'Roboto', sans-serif;
      background: #f3f6f9;
      display: flex;
      justify-content: center;
      align-items: center;
      color: #34495e;
    }

    .container {
      max-width: 900px;
      width: 90%;
      text-align: center;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 40px 50px;
      max-width: 700px;
      margin: 0 auto;
    }

    .card {
      background: white;
      border-radius: 15px;
      padding: 30px 25px;
      box-shadow: 0 6px 15px rgba(76, 161, 175, 0.15);
      cursor: pointer;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-decoration: none;
      color: #34495e;
      user-select: none;
    }

    .card:hover {
      transform: translateY(-10px) scale(1.03);
      box-shadow: 0 12px 25px rgba(76, 161, 175, 0.35);
      background: #e3f0f4;
    }

    .card h3 {
      margin: 0;
      font-size: 1.4rem;
      font-weight: 600;
      margin-bottom: 10px;
    }

    .card p.description {
      font-size: 0.95rem;
      color: #607d8b;
      margin: 0;
      max-width: 220px;
      line-height: 1.3;
    }

    /* Responsive */
    @media (max-width: 600px) {
      .grid {
        grid-template-columns: 1fr;
        gap: 30px;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="grid" role="navigation" aria-label="Staff Management Actions">
      <a href="addAttendance.jsp" target="f3" class="card" tabindex="0" aria-label="Add Staff">
        <h3>Mark Attendance</h3>
        <p class="description">Add attendance records for students to the system easily.</p>
      </a>

      <a href="viewAttendance.jsp" target="f3" class="card" tabindex="0" aria-label="View Staff">
        <h3>View Attendance</h3>
        <p class="description">Browse and search for the attendance records of students.</p>
      </a>

      <a href="deleteAttendance.jsp" target="f3" class="card" tabindex="0" aria-label="Delete Staff">
        <h3>Delete Attendance</h3>
        <p class="description">Remove the attendance records of students from the system.</p>
      </a>

      <a href="modifyAttendance.jsp" target="f3" class="card" tabindex="0" aria-label="Modify Staff">
        <h3>Modify Attendance</h3>
        <p class="description">Modify the attendance records of students in the system.</p>
      </a>
    </div>
  </div>
</body>
</html>
