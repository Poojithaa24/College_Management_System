<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Document Management</title>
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
      color: #34495e;
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    .container {
      width: 100%;
      max-width: 960px;
      padding: 40px 20px;
      text-align: center;
    }

    h1 {
      font-family: 'Poppins', sans-serif;
      font-size: 2.2rem;
      margin-bottom: 40px;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 30px;
      justify-content: center;
    }

    .card {
      background: white;
      border-radius: 20px;
      padding: 35px 25px;
      box-shadow: 0 8px 18px rgba(0, 0, 0, 0.08);
      text-decoration: none;
      color: #34495e;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
      transform: translateY(-6px) scale(1.02);
      box-shadow: 0 14px 28px rgba(0, 0, 0, 0.12);
      background: #eaf2f6;
    }

    .icon {
      font-size: 2.5rem;
      margin-bottom: 15px;
    }

    .card h3 {
      margin: 0;
      font-size: 1.3rem;
      font-weight: 600;
      margin-bottom: 10px;
    }

    .card p {
      font-size: 0.95rem;
      color: #607d8b;
      margin: 0;
      line-height: 1.4;
    }

    @media (max-width: 600px) {
      h1 {
        font-size: 1.8rem;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <h1>Document Management</h1>
    <div class="grid" role="navigation" aria-label="Document Options">
      <a href="addDocuments.jsp" target="f3" class="card" tabindex="0" aria-label="Add Documents">
        <div class="icon"></div>
        <h3>Add request</h3>
        <p>Add a new request for bonafide.</p>
      </a>

      <a href="viewDocuments.jsp" target="f3" class="card" tabindex="0" aria-label="View Status">
        <div class="icon"></div>
        <h3>View Status</h3>
        <p>Check current document verification status.</p>
      </a>

      <a href="deleteDocuments.jsp" target="f3" class="card" tabindex="0" aria-label="Delete Documents">
        <div class="icon"></div>
        <h3>Delete Documents</h3>
        <p>Remove any request no longer needed.</p>
      </a>
    </div>
  </div>
</body>
</html>
