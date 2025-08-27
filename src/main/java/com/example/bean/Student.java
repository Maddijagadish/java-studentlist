package com.example.bean;

public class Student {
    private int rollNo;
    private String name;
    private String studentClass;

    public Student(int rollNo, String name, String studentClass) {
        this.rollNo = rollNo;
        this.name = name;
        this.studentClass = studentClass;
    }

    public int getRollNo() { 
    	return rollNo; 
    	}
    public String getName() {
    	return name; 
    	}
    public String getStudentClass() { 
    	return studentClass; 
    	}
}

