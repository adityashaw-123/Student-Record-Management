package org.example.studentrecordmanagement.dto;

import lombok.Data;

@Data
public class StudentDTO {
    private Long id;
    private String name;
    private String rollNo;
    private String course;
    private String email;
}
