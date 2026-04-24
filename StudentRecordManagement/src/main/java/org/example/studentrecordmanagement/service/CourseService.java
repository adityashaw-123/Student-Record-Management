package org.example.studentrecordmanagement.service;

import org.example.studentrecordmanagement.model.Course;
import org.example.studentrecordmanagement.repository.CourseRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CourseService {

    private final CourseRepository courseRepository;

    public CourseService(CourseRepository courseRepository) {
        this.courseRepository = courseRepository;
    }

    @jakarta.annotation.PostConstruct
    public void seedInitialCourses() {
        if (courseRepository.count() == 0) {
            java.util.List<Course> seedCourses = java.util.Arrays.asList(
                createCourseData("Java Programming Masterclass", 1500.0),
                createCourseData("C++ for Beginners", 1200.0),
                createCourseData("Python Data Structures", 1300.0),
                createCourseData("JavaScript & DOM", 1400.0),
                createCourseData("Advanced Web Development", 2500.0),
                createCourseData("SQL Database Management", 1100.0),
                createCourseData("NoSQL MongoDB Basics", 1150.0),
                createCourseData("Spring Boot Microservices", 3000.0),
                createCourseData("React Native Mobile App", 2800.0),
                createCourseData("Angular Architecture", 2700.0),
                createCourseData("Data Structures & Algorithms", 2000.0),
                createCourseData("Machine Learning with Python", 3500.0),
                createCourseData("Cloud Computing (AWS)", 3200.0),
                createCourseData("Cybersecurity Foundations", 1800.0),
                createCourseData("DevOps & Docker", 2600.0)
            );
            courseRepository.saveAll(seedCourses);
        }
    }

    private Course createCourseData(String name, Double fee) {
        Course c = new Course();
        c.setName(name);
        c.setFee(fee);
        return c;
    }

    public List<Course> getAllCourses() {
        return courseRepository.findAll();
    }

    public Course getCourseById(Long id) {
        return courseRepository.findById(id).orElse(null);
    }

    public void saveCourse(Course course) {
        courseRepository.save(course);
    }

    public void deleteCourse(Long id) {
        courseRepository.deleteById(id);
    }
}
