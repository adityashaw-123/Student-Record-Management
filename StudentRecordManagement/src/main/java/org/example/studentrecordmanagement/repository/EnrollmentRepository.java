package org.example.studentrecordmanagement.repository;

import org.example.studentrecordmanagement.model.Enrollment;
import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.model.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EnrollmentRepository extends JpaRepository<Enrollment, Long> {
    List<Enrollment> findByStudent(Student student);
    List<Enrollment> findByCourse(Course course);
    boolean existsByStudentAndCourse(Student student, Course course);
}
