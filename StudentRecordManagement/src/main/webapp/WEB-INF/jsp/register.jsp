<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Registration</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .auth-box { width: 550px; }
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 0 15px; }
        .full-width { grid-column: 1 / -1; }
    </style>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const courseData = {
                "Engineering": ["Computer Engineering", "IT", "AIDS", "AIML", "E&TC", "E&CS", "IoT"],
                "BSC": ["Computer Science", "Information Technology", "Mathematics", "Physics"]
            };
            const degreeSelect = document.getElementById("degree");
            const courseSelect = document.getElementById("course");

            if (degreeSelect) {
                degreeSelect.addEventListener("change", function() {
                    const selectedDegree = this.value;
                    courseSelect.innerHTML = '<option value="">Select Course/Branch...</option>';
                    if (selectedDegree && courseData[selectedDegree]) {
                        courseData[selectedDegree].forEach(function(course) {
                            const option = document.createElement("option");
                            option.value = course; option.textContent = course;
                            courseSelect.appendChild(option);
                        });
                    }
                });
            }
        });
    </script>
</head>
<body>
    <div class="auth-wrapper" style="padding: 40px 0;">
        <div class="auth-box">
            <div class="auth-header">
                <h2>🎓 SMS</h2>
                <p>New Account Registration</p>
            </div>
            
            <div class="auth-body">
                <form action="${pageContext.request.contextPath}/register" method="post" class="form-grid">
                    <!-- Ensure the correct role is submitted -->
                    <c:if test="${not empty roleType}">
                        <input type="hidden" name="role" value="${roleType}">
                    </c:if>
                    <c:if test="${empty roleType}">
                        <input type="hidden" name="role" value="STUDENT">
                    </c:if>

                    <div class="form-group full-width">
                        <label>Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                    </div>
                    
                    <div class="form-group full-width">
                        <label>Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="user@domain.com" required>
                    </div>

                    <div class="form-group full-width">
                        <label>Password</label>
                        <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                    
                    <!-- STUDENT SPECIFIC FIELDS -->
                    <c:if test="${roleType == 'STUDENT' || empty roleType}">
                        <div class="form-group">
                            <label>Roll Number</label>
                            <input type="text" name="rollNo" class="form-control" placeholder="101" required>
                        </div>
                        <div class="form-group">
                            <label>Academic Year</label>
                            <select name="year" class="form-control" required>
                                <option value="">Select...</option>
                                <option value="First">First Year</option>
                                <option value="Second">Second Year</option>
                                <option value="Third">Third Year</option>
                                <option value="Fourth">Fourth Year</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label>Degree Level</label>
                            <select name="degree" id="degree" class="form-control" required>
                                <option value="">Select...</option>
                                <option value="Engineering">Engineering</option>
                                <option value="BSC">B.SC</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Course / Branch</label>
                            <select name="course" id="course" class="form-control" required>
                                <option value="">Select...</option>
                            </select>
                        </div>

                        <div class="form-group full-width">
                            <label>Division</label>
                            <select name="division" class="form-control" required>
                                <option value="">Select...</option>
                                <option value="A">Division A</option><option value="B">Division B</option>
                                <option value="C">Division C</option><option value="D">Division D</option>
                            </select>
                        </div>
                    </c:if>

                    <div class="full-width">
                        <h3 style="margin: 20px 0;">Create ${roleType == 'ADMIN' ? 'Teacher' : 'Student'} Account</h3>
                        <button type="submit" class="auth-btn">Create Account</button>
                    </div>
                </form>

                <div class="auth-link" style="margin-top: 20px; text-align: center;">
                    Already have an account? <a href="${pageContext.request.contextPath}/login<c:if test="${not empty roleType}">?role=${roleType}</c:if>">Sign In</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
