package org.example.studentrecordmanagement.service;

import org.example.studentrecordmanagement.model.Marks;
import org.example.studentrecordmanagement.model.Student;
import org.example.studentrecordmanagement.model.User;
import org.example.studentrecordmanagement.repository.MarksRepository;
import org.example.studentrecordmanagement.repository.StudentRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class StudentService {

    private final StudentRepository studentRepository;
    private final MarksRepository marksRepository;

    public StudentService(StudentRepository studentRepository, MarksRepository marksRepository) {
        this.studentRepository = studentRepository;
        this.marksRepository = marksRepository;
    }

    public Student getStudentByUser(User user) {
        return studentRepository.findByUser(user).orElse(null);
    }

    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    public List<Marks> getMarksForStudent(Student student) {
        return marksRepository.findByStudent(student);
    }

    public Student getStudentById(Long id) {
        return studentRepository.findById(id).orElse(null);
    }

    public void addMarks(Long studentId, String semester, String subject, Double marks, Double attendance, String hwStatus, String progressLevel, Double cgpa) {
        Student student = getStudentById(studentId);
        if (student != null) {
            Marks academicRecord = new Marks();
            academicRecord.setStudent(student);
            academicRecord.setSemester(semester);
            academicRecord.setSubject(subject);
            academicRecord.setMarks(marks);
            academicRecord.setAttendance(attendance);
            academicRecord.setHwStatus(hwStatus);
            academicRecord.setProgressLevel(progressLevel);
            academicRecord.setCgpa(cgpa);
            marksRepository.save(academicRecord);
        }
    }

    public void deleteStudent(Long id) {
        studentRepository.deleteById(id);
    }

    public void updateStudent(Long id, Student updatedData) {
        Student existing = getStudentById(id);
        if (existing != null) {
            existing.setName(updatedData.getName());
            existing.setRollNo(updatedData.getRollNo());
            existing.setDegree(updatedData.getDegree());
            existing.setCourse(updatedData.getCourse());
            existing.setYear(updatedData.getYear());
            existing.setDivision(updatedData.getDivision());
            studentRepository.save(existing);
        }
    }
}
