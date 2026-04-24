package org.example.studentrecordmanagement.dto;

import lombok.Data;

@Data
public class RegisterRequest {
    private String password;
    private String name;
    private String rollNo;
    private String degree;
    private String course;
    private String year;
    private String division;
    private String email;
    private String role;
}
