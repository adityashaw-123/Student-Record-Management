package org.example.studentrecordmanagement.repository;

import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface StudentRepository extends JpaRepository<Student, Long> {
    Optional<Student> findByUser(User user);
    Optional<Student> findByRollNo(String rollNo);
}
