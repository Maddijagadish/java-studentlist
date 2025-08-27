<%@ page import="com.example.bean.Student" %>
<%
  Student s = (Student) request.getAttribute("student");
%>
<!DOCTYPE html>
<html>
<head>
  <title>Edit Student</title>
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
      margin-top: 50px;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      width: 400px;
      text-align: center;
    }
    h2 {
      color: #2c3e50;
      margin-bottom: 20px;
    }
    form {
      text-align: left;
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
      background: #3498db;
      color: white;
      border: none;
      padding: 10px;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      transition: background 0.3s ease;
    }
    button:hover {
      background: #2c80b4;
    }
    .cancel-link {
      display: inline-block;
      margin-top: 15px;
      text-decoration: none;
      color: #fff;
      background: #e74c3c;
      padding: 8px 16px;
      border-radius: 6px;
      transition: background 0.3s ease;
    }
    .cancel-link:hover {
      background: #c0392b;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>Edit Student</h2>
    <form action="students" method="post">
      <input type="hidden" name="action" value="update">
      <input type="hidden" name="rollNo" value="<%= s.getRollNo() %>">

      <label for="name">Name:</label>
      <input type="text" name="name" id="name" value="<%= s.getName() %>" required>

      <label for="studentClass">Class:</label>
      <input type="text" name="studentClass" id="studentClass" value="<%= s.getStudentClass() %>" required>

      <button type="submit">Update</button>
    </form>
    <a href="students" class="cancel-link">Cancel</a>
  </div>
</body>
</html>
