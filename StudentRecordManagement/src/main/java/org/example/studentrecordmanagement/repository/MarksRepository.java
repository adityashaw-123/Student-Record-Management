package org.example.studentrecordmanagement.repository;

import org.example.studentrecordmanagement.model.Marks;
import org.example.studentrecordmanagement.model.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface MarksRepository extends JpaRepository<Marks, Long> {
    List<Marks> findByStudent(Student student);
}
