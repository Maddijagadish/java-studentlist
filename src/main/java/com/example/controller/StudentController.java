package com.example.controller;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.example.bean.Student;

@WebServlet("/students")
public class StudentController extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/schooldb", "root", "Jagadish#2004");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "edit":
                    showEditForm(req, resp);
                    break;
                case "delete":
                    deleteStudent(req, resp);
                    break;
                default:
                    listStudents(req, resp);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "insert";

        try {
            switch (action) {
                case "update":
                    updateStudent(req, resp);
                    break;
                case "insert":
                default:
                    insertStudent(req, resp);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listStudents(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {
        List<Student> students = new ArrayList<>();
        try (Connection conn = getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM students")) {
            while (rs.next()) {
                students.add(new Student(
                    rs.getInt("roll_no"),
                    rs.getString("name"),
                    rs.getString("class")
                ));
            }
        }
        req.setAttribute("students", students);
        req.getRequestDispatcher("studentlist.jsp").forward(req, resp);
    }

    private void insertStudent(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {
        String name = req.getParameter("name");
        String cls = req.getParameter("studentClass");

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(
                 "INSERT INTO students (name, class) VALUES (?, ?)")) {
            ps.setString(1, name);
            ps.setString(2, cls);
            ps.executeUpdate();
        }
        resp.sendRedirect("students");
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {
        int id = Integer.parseInt(req.getParameter("id"));
        Student student = null;
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM students WHERE roll_no=?")) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                student = new Student(rs.getInt("roll_no"),
                                      rs.getString("name"),
                                      rs.getString("class"));
            }
        }
        req.setAttribute("student", student);
        req.getRequestDispatcher("edit.jsp").forward(req, resp);
    }

    private void updateStudent(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {
        int id = Integer.parseInt(req.getParameter("rollNo"));
        String name = req.getParameter("name");
        String cls = req.getParameter("studentClass");

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(
                 "UPDATE students SET name=?, class=? WHERE roll_no=?")) {
            ps.setString(1, name);
            ps.setString(2, cls);
            ps.setInt(3, id);
            ps.executeUpdate();
        }
        resp.sendRedirect("students");
    }

    private void deleteStudent(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {
        int id = Integer.parseInt(req.getParameter("id"));
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM students WHERE roll_no=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
        resp.sendRedirect("students");
    }
}





