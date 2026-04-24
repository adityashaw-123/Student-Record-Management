package org.example.studentrecordmanagement.service;

import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.repository.UserRepository;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @jakarta.annotation.PostConstruct
    public void seedAdmin() {
        if (userRepository.findByEmail("admin@gmail.com").isEmpty()) {
            createAdmin("admin@gmail.com", "admin123");
        }
    }

    public User createAdmin(String email, String password) {
        if (userRepository.findByEmail(email).isPresent()) {
            return userRepository.findByEmail(email).get();
        }
        User admin = new User();
        admin.setEmail(email);
        admin.setPassword(password); // Should use BCrypt in prod
        admin.setRole("ADMIN");
        return userRepository.save(admin);
    }
}
