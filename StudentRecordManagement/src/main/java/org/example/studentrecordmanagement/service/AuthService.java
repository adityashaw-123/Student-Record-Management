package org.example.studentrecordmanagement.service;

import org.example.studentrecordmanagement.dto.LoginRequest;
import org.example.studentrecordmanagement.dto.RegisterRequest;
import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.repository.StudentRepository;
import org.example.studentrecordmanagement.repository.UserRepository;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final StudentRepository studentRepository;

    public AuthService(UserRepository userRepository, StudentRepository studentRepository) {
        this.userRepository = userRepository;
        this.studentRepository = studentRepository;
    }

    public User registerStudent(RegisterRequest request) {
        if (userRepository.findByEmail(request.getEmail()).isPresent()) {
            throw new RuntimeException("Email already exists!");
        }

        User user = new User();
        user.setEmail(request.getEmail());
        user.setPassword(request.getPassword()); // Consider encrypting this in a real app
        
        String role = request.getRole() != null && "ADMIN".equalsIgnoreCase(request.getRole()) ? "ADMIN" : "STUDENT";
        user.setRole(role);
        user = userRepository.save(user);

        if ("STUDENT".equals(role)) {
            Student student = new Student();
            student.setUser(user);
            student.setName(request.getName());
            student.setRollNo(request.getRollNo());
            student.setDegree(request.getDegree());
            student.setCourse(request.getCourse());
            student.setYear(request.getYear());
            student.setDivision(request.getDivision());
            studentRepository.save(student);
        }

        return user;
    }

    public User login(LoginRequest request) {
        Optional<User> userOptional = userRepository.findByEmail(request.getEmail());
        if (userOptional.isPresent()) {
            User user = userOptional.get();
            if (user.getPassword().equals(request.getPassword()) && 
                user.getRole().equals(request.getRole())) {
                return user;
            }
        }
        return null;
    }
}
