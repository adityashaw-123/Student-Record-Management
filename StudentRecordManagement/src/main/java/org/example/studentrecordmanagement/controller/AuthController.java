package org.example.studentrecordmanagement.controller;

import org.example.studentrecordmanagement.dto.LoginRequest;
import org.example.studentrecordmanagement.dto.RegisterRequest;
import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.service.AuthService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @GetMapping("/")
    public String showLandingPage() {
        return "index";
    }

    @GetMapping("/login")
    public String showLoginForm(@RequestParam(value = "role", required = false) String role, Model model) {
        LoginRequest req = new LoginRequest();
        if (role != null) req.setRole(role);
        model.addAttribute("loginRequest", req);
        model.addAttribute("roleType", role);
        return "login";
    }

    @PostMapping("/login")
    public String login(@ModelAttribute LoginRequest loginRequest, HttpSession session, Model model) {
        User user = authService.login(loginRequest);
        if (user != null) {
            session.setAttribute("loggedInUser", user);
            if ("ADMIN".equals(user.getRole())) {
                return "redirect:/admin/dashboard";
            } else {
                return "redirect:/student/dashboard";
            }
        }
        model.addAttribute("error", "Invalid credentials");
        return "login";
    }

    @GetMapping("/register")
    public String showRegisterForm(@RequestParam(value = "role", required = false) String role, Model model) {
        RegisterRequest req = new RegisterRequest();
        if (role != null) req.setRole(role);
        model.addAttribute("registerRequest", req);
        model.addAttribute("roleType", role);
        return "register";
    }

    @PostMapping("/register")
    public String register(@ModelAttribute RegisterRequest registerRequest, Model model, HttpSession session) {
        try {
            authService.registerStudent(registerRequest);
            User currentUser = (User) session.getAttribute("loggedInUser");
            if (currentUser != null && "ADMIN".equals(currentUser.getRole())) {
                return "redirect:/admin/dashboard?studentAdded=true";
            }
            return "redirect:/login?registered";
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            return "register";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}
