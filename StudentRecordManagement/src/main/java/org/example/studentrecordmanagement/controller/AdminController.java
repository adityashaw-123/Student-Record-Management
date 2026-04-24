package org.example.studentrecordmanagement.controller;

import org.example.studentrecordmanagement.dto.StudentDashboardDTO;
import org.example.studentrecordmanagement.model.Notice;
import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.service.EnrollmentService;
import org.example.studentrecordmanagement.service.NoticeService;
import org.example.studentrecordmanagement.service.StudentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final StudentService studentService;
    private final EnrollmentService enrollmentService;
    private final NoticeService noticeService;

    public AdminController(StudentService studentService, EnrollmentService enrollmentService, NoticeService noticeService) {
        this.studentService = studentService;
        this.enrollmentService = enrollmentService;
        this.noticeService = noticeService;
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }

        List<StudentDashboardDTO> studentDTOs = studentService.getAllStudents().stream()
                .map(s -> new StudentDashboardDTO(
                        s, 
                        enrollmentService.getCoursesCount(s), 
                        enrollmentService.getTotalFee(s)
                )).collect(Collectors.toList());
        model.addAttribute("students", studentDTOs);
        return "admin-dashboard";
    }

    @PostMapping("/delete-student")
    public String deleteStudent(@RequestParam("id") Long id) {
        studentService.deleteStudent(id);
        return "redirect:/admin/dashboard?deleted=true";
    }

    @GetMapping("/student/{id}")
    public String viewStudent(@org.springframework.web.bind.annotation.PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        org.example.studentrecordmanagement.model.Student student = studentService.getStudentById(id);
        if (student == null) {
            return "redirect:/admin/dashboard";
        }
        model.addAttribute("student", student);
        model.addAttribute("marks", studentService.getMarksForStudent(student));
        return "admin-student-view";
    }

    @PostMapping("/add-marks")
    public String addMarks(@RequestParam("studentId") Long studentId, 
                           @RequestParam("semester") String semester,
                           @RequestParam("subject") String subject,
                           @RequestParam("marks") Double marks,
                           @RequestParam("attendance") Double attendance,
                           @RequestParam("hwStatus") String hwStatus,
                           @RequestParam("progressLevel") String progressLevel,
                           @RequestParam("cgpa") Double cgpa) {
        studentService.addMarks(studentId, semester, subject, marks, attendance, hwStatus, progressLevel, cgpa);
        return "redirect:/admin/dashboard?marksAdded=true";
    }

    @GetMapping("/edit-student/{id}")
    public String editStudent(@org.springframework.web.bind.annotation.PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        Student student = studentService.getStudentById(id);
        if (student == null) {
            return "redirect:/admin/dashboard";
        }
        model.addAttribute("student", student);
        return "admin-edit-student";
    }

    @PostMapping("/update-student")
    public String updateStudent(@org.springframework.web.bind.annotation.ModelAttribute Student student, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            return "redirect:/login";
        }
        studentService.updateStudent(student.getId(), student);
        return "redirect:/admin/dashboard?studentUpdated=true";
    }

    // --- NOTICE BOARD ---
    @GetMapping("/notices")
    public String viewNotices(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null || !"ADMIN".equals(((User) session.getAttribute("loggedInUser")).getRole())) return "redirect:/login";
        model.addAttribute("notices", noticeService.getAllNotices());
        return "admin-notices";
    }

    @PostMapping("/notices/save")
    public String saveNotice(@RequestParam("title") String title, @RequestParam("content") String content, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null || !"ADMIN".equals(user.getRole())) return "redirect:/login";
        
        Notice notice = new Notice();
        notice.setTitle(title);
        notice.setContent(content);
        notice.setAuthor("Admin"); // Could be user.getEmail()
        noticeService.saveNotice(notice);
        return "redirect:/admin/notices?success=true";
    }

    // --- TARGETED STUDENT SEARCH ---
    @GetMapping("/update-student/search")
    public String searchStudentForm(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null || !"ADMIN".equals(((User) session.getAttribute("loggedInUser")).getRole())) return "redirect:/login";
        // If a search was performed
        return "admin-update-student-search";
    }

    @PostMapping("/update-student/search/execute")
    public String executeStudentSearch(@RequestParam("course") String course, 
                                       @RequestParam("year") String year, 
                                       @RequestParam("rollNo") String rollNo, 
                                       HttpSession session) {
        if (session.getAttribute("loggedInUser") == null || !"ADMIN".equals(((User) session.getAttribute("loggedInUser")).getRole())) return "redirect:/login";
        // Let's do a simple filter
        List<Student> students = studentService.getAllStudents();
        Student target = students.stream()
            .filter(s -> s.getCourse().equalsIgnoreCase(course) && s.getYear().equalsIgnoreCase(year) && s.getRollNo().equalsIgnoreCase(rollNo))
            .findFirst().orElse(null);
        
        if (target != null) {
            return "redirect:/admin/edit-student/" + target.getId();
        }
        return "redirect:/admin/update-student/search?error=NotFound";
    }
}
