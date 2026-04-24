package org.example.studentrecordmanagement.dto;

import org.example.studentrecordmanagement.model.Student;
import lombok.Data;

@Data
public class StudentDashboardDTO {
    private Student student;
    private int coursesCount;
    private Double totalFee;

    public StudentDashboardDTO(Student student, int coursesCount, Double totalFee) {
        this.student = student;
        this.coursesCount = coursesCount;
        this.totalFee = totalFee;
    }
}
