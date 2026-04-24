package org.example.studentrecordmanagement.controller;

import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.service.CourseService;
import org.example.studentrecordmanagement.service.EnrollmentService;
import org.example.studentrecordmanagement.service.StudentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/enrollments")
public class EnrollmentController {

    private final EnrollmentService enrollmentService;
    private final StudentService studentService;
    private final CourseService courseService;

    public EnrollmentController(EnrollmentService enrollmentService, StudentService studentService, CourseService courseService) {
        this.enrollmentService = enrollmentService;
        this.studentService = studentService;
        this.courseService = courseService;
    }

    private boolean checkAdmin(HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "ADMIN".equals(user.getRole());
    }


    @GetMapping("/list")
    public String listEnrollments(@RequestParam(value = "courseId", required = false) Long courseId, HttpSession session, Model model) {
        if (!checkAdmin(session)) return "redirect:/login";
        model.addAttribute("courses", courseService.getAllCourses());
        
        if (courseId != null) {
            org.example.studentrecordmanagement.model.Course selectedCourse = courseService.getCourseById(courseId);
            model.addAttribute("selectedCourseId", courseId);
            java.util.List<org.example.studentrecordmanagement.model.Enrollment> all = enrollmentService.getAllEnrollments();
            java.util.List<org.example.studentrecordmanagement.model.Enrollment> filtered = all.stream().filter(e -> e.getCourse().getId().equals(courseId)).collect(java.util.stream.Collectors.toList());
            model.addAttribute("enrollments", filtered);
        } else {
            model.addAttribute("enrollments", null); // Or empty list, so it forces them to pick one.
        }
        return "admin-enrolled-students";
    }
}
