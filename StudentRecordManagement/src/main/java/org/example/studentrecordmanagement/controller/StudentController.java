package org.example.studentrecordmanagement.controller;

import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.model.Course;
import org.example.studentrecordmanagement.model.Enrollment;
import org.example.studentrecordmanagement.service.StudentService;
import org.example.studentrecordmanagement.service.CourseService;
import org.example.studentrecordmanagement.service.EnrollmentService;
import org.example.studentrecordmanagement.service.NoticeService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/student")
public class StudentController {

    private final StudentService studentService;
    private final org.example.studentrecordmanagement.repository.UserRepository userRepository;
    private final CourseService courseService;
    private final EnrollmentService enrollmentService;
    private final NoticeService noticeService;

    public StudentController(StudentService studentService, 
                             org.example.studentrecordmanagement.repository.UserRepository userRepository,
                             CourseService courseService,
                             EnrollmentService enrollmentService,
                             NoticeService noticeService) {
        this.studentService = studentService;
        this.userRepository = userRepository;
        this.courseService = courseService;
        this.enrollmentService = enrollmentService;
        this.noticeService = noticeService;
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }

        Student student = studentService.getStudentByUser(user);
        model.addAttribute("student", student);
        if (student != null) {
            model.addAttribute("marks", studentService.getMarksForStudent(student));
            model.addAttribute("myEnrollments", enrollmentService.getEnrollmentsForStudent(student));
            model.addAttribute("notices", noticeService.getAllNotices());
        }
        return "student-dashboard";
    }

    @PostMapping("/update-profile")
    public String updateProfile(@RequestParam("email") String email, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user != null && "STUDENT".equals(user.getRole())) {
            user.setEmail(email);
            userRepository.save(user);
            session.setAttribute("loggedInUser", user);
            return "redirect:/student/dashboard?profileUpdated=true";
        }
        return "redirect:/login";
    }

    @GetMapping("/courses")
    public String viewCourseGrid(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"STUDENT".equals(user.getRole())) return "redirect:/login";
        
        Student student = studentService.getStudentByUser(user);
        model.addAttribute("student", student);
        
        java.util.List<Enrollment> currentEnrollments = enrollmentService.getEnrollmentsForStudent(student);
        java.util.List<Long> enrolledCourseIds = currentEnrollments.stream()
            .map(e -> e.getCourse().getId())
            .collect(java.util.stream.Collectors.toList());
            
        java.util.List<Course> availableCourses = courseService.getAllCourses().stream()
            .filter(c -> !enrolledCourseIds.contains(c.getId()))
            .collect(java.util.stream.Collectors.toList());
            
        model.addAttribute("availableCourses", availableCourses);
        return "student-course-grid";
    }

    @GetMapping("/payment")
    public String viewPaymentPage(@RequestParam("courseId") Long courseId, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"STUDENT".equals(user.getRole())) return "redirect:/login";
        
        Course course = courseService.getCourseById(courseId);
        model.addAttribute("course", course);
        return "payment";
    }

    @PostMapping("/pay")
    public String processPayment(@RequestParam("courseId") Long courseId, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"STUDENT".equals(user.getRole())) return "redirect:/login";

        Student student = studentService.getStudentByUser(user);
        if (student != null) {
            enrollmentService.enrollStudentInCourses(student.getId(), java.util.Collections.singletonList(courseId));
            return "redirect:/student/dashboard?paid=true";
        }
        return "redirect:/login";
    }
}
