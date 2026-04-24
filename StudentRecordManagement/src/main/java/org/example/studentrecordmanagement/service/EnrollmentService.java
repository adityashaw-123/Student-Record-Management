package org.example.studentrecordmanagement.service;

import org.example.studentrecordmanagement.model.Course;
import org.example.studentrecordmanagement.model.Enrollment;
import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.repository.CourseRepository;
import org.example.studentrecordmanagement.repository.EnrollmentRepository;
import org.example.studentrecordmanagement.repository.StudentRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class EnrollmentService {

    private final EnrollmentRepository enrollmentRepository;
    private final StudentRepository studentRepository;
    private final CourseRepository courseRepository;

    public EnrollmentService(EnrollmentRepository enrollmentRepository, 
                             StudentRepository studentRepository, 
                             CourseRepository courseRepository) {
        this.enrollmentRepository = enrollmentRepository;
        this.studentRepository = studentRepository;
        this.courseRepository = courseRepository;
    }

    public void enrollStudentInCourses(Long studentId, List<Long> courseIds) {
        Student student = studentRepository.findById(studentId).orElse(null);
        if (student == null || courseIds == null) return;

        for (Long courseId : courseIds) {
            Course course = courseRepository.findById(courseId).orElse(null);
            if (course != null && !enrollmentRepository.existsByStudentAndCourse(student, course)) {
                Enrollment enrollment = new Enrollment();
                enrollment.setStudent(student);
                enrollment.setCourse(course);
                enrollmentRepository.save(enrollment);
            }
        }
    }

    public List<Enrollment> getEnrollmentsForStudent(Student student) {
        return enrollmentRepository.findByStudent(student);
    }

    public List<Enrollment> getAllEnrollments() {
        return enrollmentRepository.findAll();
    }

    public int getCoursesCount(Student student) {
        return enrollmentRepository.findByStudent(student).size();
    }

    public Double getTotalFee(Student student) {
        List<Enrollment> enrollments = enrollmentRepository.findByStudent(student);
        return enrollments.stream().mapToDouble(e -> e.getCourse().getFee()).sum();
    }
}
