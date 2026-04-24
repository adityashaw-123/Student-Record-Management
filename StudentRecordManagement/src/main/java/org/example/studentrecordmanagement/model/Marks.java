package org.example.studentrecordmanagement.model;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name = "marks")
public class Marks {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "student_id")
    private Student student;

    private String semester;
    private String subject;
    private Double marks;         // Subject marks
    private Double attendance;    // Attendance percentage
    private String hwStatus;      // e.g. "Completed", "Pending", "Excellent"
    private String progressLevel; // e.g. "Excellent", "Good", "Needs Improvement"
    private Double cgpa;          // Overall or Subject Grade Point
}
