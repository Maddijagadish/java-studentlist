
<%@ page import="java.util.*, com.example.bean.Student" %>
<!DOCTYPE html>
<html>
<head>
  <title>Student List</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f7fa;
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
      width: 600px;
      text-align: center;
    }
    h2 {
      color: #2c3e50;
      margin-bottom: 20px;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-bottom: 20px;
    }
    th, td {
      padding: 12px;
      border: 1px solid #ddd;
      text-align: center;
    }
    th {
      background: #3498db;
      color: #fff;
    }
    tr:nth-child(even) {
      background: #f2f8fc;
    }
    tr:hover {
      background: #eaf3fb;
    }
    a {
      display: inline-block;
      text-decoration: none;
      color: #fff;
      background: #27ae60;
      padding: 10px 20px;
      border-radius: 6px;
      transition: background 0.3s ease;
    }
    a:hover {
      background: #1e8449;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2>All Students</h2>
    <table >
    <tr><th>Roll No</th><th>Name</th><th>Class</th><th>Actions</th></tr>
    <%
      List<Student> students = (List<Student>) request.getAttribute("students");
      for (Student s : students) {
    %>
      <tr>
        <td><%= s.getRollNo() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getStudentClass() %></td>
        <td>
          <a href="students?action=edit&id=<%=s.getRollNo()%>">Edit</a> |
          <a href="students?action=delete&id=<%=s.getRollNo()%>" 
             onclick="return confirm('Are you sure?')">Delete</a>
        </td>
      </tr>
    <% } %>
  </table>
    <a href="index.jsp">Back</a>
  </div>
</body>
</html>












