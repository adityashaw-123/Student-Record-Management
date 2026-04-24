<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Edit Student</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 15px; }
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
            const existingCourse = "${student.course}";

            function populateCourses(selectedDegree, preselectedCourse) {
                courseSelect.innerHTML = '<option value="">Select Course/Branch...</option>';
                if (selectedDegree && courseData[selectedDegree]) {
                    courseData[selectedDegree].forEach(function(course) {
                        const option = document.createElement("option");
                        option.value = course; 
                        option.textContent = course;
                        if (course === preselectedCourse) {
                            option.selected = true;
                        }
                        courseSelect.appendChild(option);
                    });
                }
            }

            degreeSelect.addEventListener("change", function() {
                populateCourses(this.value, "");
            });

            // Pre-populate on load based on existing data
            if(degreeSelect.value) {
                populateCourses(degreeSelect.value, existingCourse);
            }
        });
    </script>
</head>
<body>

    <div class="admin-layout">
        
        <!-- Sidebar Navigation -->
        <div class="sidebar">
            <div class="sidebar-header">
                🎓 SMS Admin
            </div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard Main</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/update-student/search" class="active">Target Student Search</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/enrollments/list">Enrolled Students</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/notices">Notice Board</a></li>
            </ul>
            <div style="margin-top: 50px; text-align: center;">
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger" style="width: 80%;">Logout</a>
            </div>
        </div>

        <!-- Main Content Wrapper -->
        <div class="main-wrapper">
            
            <div class="topbar">
                <div class="menu-toggle">☰</div>
                <div class="user-profile">👤 Admin User ▾</div>
            </div>

            <div class="content-area">
                
                <div class="page-banner" style="background: linear-gradient(135deg, var(--warning), #fb923c);">
                    <h2>Edit Student Details</h2>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline" style="border: none; color: var(--text-dark); background: white;">← Back to Dashboard</a>
                </div>
                
                <div class="white-card" style="max-width: 800px; margin: 30px auto; border-top: 4px solid var(--warning);">
                    <div class="table-header" style="margin-bottom: 20px;">
                        <h3>📝 Update Information for ${student.name}</h3>
                    </div>
                    
                    <form action="${pageContext.request.contextPath}/admin/update-student" method="post" class="form-grid">
                        <input type="hidden" name="id" value="${student.id}">
                        
                        <div class="form-group full-width">
                            <label>Full Name</label>
                            <input type="text" name="name" class="form-control" value="${student.name}" required style="border: 1px solid #ddd;">
                        </div>

                        <div class="form-group">
                            <label>Roll Number</label>
                            <input type="text" name="rollNo" class="form-control" value="${student.rollNo}" required style="border: 1px solid #ddd;">
                        </div>

                        <div class="form-group">
                            <label>Academic Year</label>
                            <select name="year" class="form-control" required style="border: 1px solid #ddd;">
                                <option value="First" ${student.year == 'First' ? 'selected' : ''}>First Year</option>
                                <option value="Second" ${student.year == 'Second' ? 'selected' : ''}>Second Year</option>
                                <option value="Third" ${student.year == 'Third' ? 'selected' : ''}>Third Year</option>
                                <option value="Fourth" ${student.year == 'Fourth' ? 'selected' : ''}>Fourth Year</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label>Degree Level</label>
                            <select name="degree" id="degree" class="form-control" required style="border: 1px solid #ddd;">
                                <option value="">Select...</option>
                                <option value="Engineering" ${student.degree == 'Engineering' ? 'selected' : ''}>Engineering</option>
                                <option value="BSC" ${student.degree == 'BSC' ? 'selected' : ''}>B.SC</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Course / Branch</label>
                            <select name="course" id="course" class="form-control" required style="border: 1px solid #ddd;">
                                <option value="${student.course}">${student.course}</option>
                                <!-- Populated dynamically by JS -->
                            </select>
                        </div>

                        <div class="form-group full-width">
                            <label>Division</label>
                            <select name="division" class="form-control" required style="border: 1px solid #ddd;">
                                <option value="A" ${student.division == 'A' ? 'selected' : ''}>Division A</option>
                                <option value="B" ${student.division == 'B' ? 'selected' : ''}>Division B</option>
                                <option value="C" ${student.division == 'C' ? 'selected' : ''}>Division C</option>
                                <option value="D" ${student.division == 'D' ? 'selected' : ''}>Division D</option>
                            </select>
                        </div>
                        
                        <div class="full-width" style="margin-top: 20px;">
                            <button type="submit" class="btn btn-primary" style="width: 100%; justify-content: center; padding: 12px; font-size: 1.1rem; background: var(--warning); border-color: var(--warning);">
                                💾 Save Changes
                            </button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
</body>
</html>
