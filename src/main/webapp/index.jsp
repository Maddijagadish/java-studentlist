<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Student App</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f0f4f8;
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      min-height: 100vh;
    }
    .container {
      background: #ffffff;
      margin-top: 40px;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      width: 400px;
      text-align: center;
    }
    h2 {
      color: #2c3e50;
      margin-bottom: 10px;
    }
    a {
      display: inline-block;
      margin-bottom: 20px;
      text-decoration: none;
      color: #ffffff;
      background: #3498db;
      padding: 8px 16px;
      border-radius: 6px;
      transition: background 0.3s ease;
    }
    a:hover {
      background: #2980b9;
    }
    form {
      text-align: left;
    }
    h3 {
      color: #34495e;
      margin-bottom: 10px;
    }
    label {
      font-weight: bold;
      color: #555;
    }
    input {
      width: 100%;
      padding: 8px;
      margin: 6px 0 15px 0;
      border: 1px solid #ccc;
      border-radius: 6px;
      box-sizing: border-box;
    }
    button {
      width: 100%;
      background: #27ae60;
      color: white;
      border: none;
      padding: 10px;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      transition: background 0.3s ease;
    }
    button:hover {
      background: #1e8449;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Student Management</h2>
    <a href="students">View Students</a>
    <form action="students" method="post">
    <input type="hidden" name="action" value="insert">
    <h3>Add Student</h3>
    Name: <input type="text" name="name" required><br>
    Class: <input type="text" name="studentClass" required><br>
    <button type="submit">Add</button>
  </form>
  </div>
</body>
</html>




















