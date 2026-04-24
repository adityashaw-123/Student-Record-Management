<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Enrollment Details</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 15px; }
        .full-width { grid-column: 1 / -1; }
    </style>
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
                
                <div class="page-banner">
                    <h2>Enrollment Details</h2>
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline" style="border: none; color: var(--text-dark); background: white;">← Back to Students</a>
                </div>
                
                <div class="split-grid">
                    
                    <!-- Left Column: Student Info -->
                    <div class="white-card">
                        <div class="table-header">
                            <h3>👤 Student Information</h3>
                        </div>
                        <div style="margin-bottom: 20px;">
                            <p style="margin: 5px 0;"><strong>Name:</strong> ${student.name}</p>
                            <p style="margin: 5px 0;"><strong>Email:</strong> <span style="color: var(--primary);">${student.user.email}</span></p>
                        </div>
                        
                        <div style="background: var(--bg-light); border-radius: 8px; padding: 15px; border: 1px solid var(--border-color);">
                            <div style="display: flex; justify-content: space-between; border-bottom: 1px solid var(--border-color); padding-bottom: 10px; margin-bottom: 10px;">
                                <span>Total Semesters</span>
                                <strong>${marks.size()}</strong>
                            </div>
                            <div style="display: flex; justify-content: space-between;">
                                <span>Identity ID</span>
                                <strong>#${student.id}</strong>
                            </div>
                        </div>

                        <hr style="border: none; border-top: 1px solid var(--border-color); margin: 30px 0;">

                        <div class="table-header">
                            <h3>➕ Add Subject Details</h3>
                        </div>
                        <form action="${pageContext.request.contextPath}/admin/add-marks" method="post" class="form-grid">
                            <input type="hidden" name="studentId" value="${student.id}">
                            
                            <div class="form-group full-width">
                                <label>Semester Selection</label>
                                <select name="semester" class="form-control" required style="border: 1px solid #ddd;">
                                    <option value="Semester 1">Semester 1</option> <option value="Semester 2">Semester 2</option>
                                    <option value="Semester 3">Semester 3</option> <option value="Semester 4">Semester 4</option>
                                    <option value="Semester 5">Semester 5</option> <option value="Semester 6">Semester 6</option>
                                    <option value="Semester 7">Semester 7</option> <option value="Semester 8">Semester 8</option>
                                </select>
                            </div>

                            <div class="form-group full-width">
                                <label>Course Name</label>
                                <input type="text" name="subject" class="form-control" placeholder="e.g. Data Structures" required style="border: 1px solid #ddd;">
                            </div>

                            <div class="form-group">
                                <label>Fee / Marks</label>
                                <input type="number" step="0.5" name="marks" class="form-control" required style="border: 1px solid #ddd;">
                            </div>

                            <div class="form-group">
                                <label>Attendance %</label>
                                <input type="number" step="0.1" name="attendance" class="form-control" required style="border: 1px solid #ddd;">
                            </div>

                            <div class="form-group">
                                <label>CGPA</label>
                                <input type="number" step="0.1" name="cgpa" class="form-control" required style="border: 1px solid #ddd;">
                            </div>

                            <div class="form-group">
                                <label>HW Status</label>
                                <select name="hwStatus" class="form-control" required style="border: 1px solid #ddd;">
                                    <option value="Completed">Completed</option>
                                    <option value="Pending">Pending</option>
                                </select>
                            </div>

                            <div class="form-group full-width">
                                <label>Progress</label>
                                <select name="progressLevel" class="form-control" required style="border: 1px solid #ddd;">
                                    <option value="Excellent">Excellent</option>
                                    <option value="Good">Good</option>
                                    <option value="Average">Average</option>
                                </select>
                            </div>
                            
                            <div class="full-width" style="margin-top: 10px;">
                                <button type="submit" class="btn btn-primary" style="width: 100%; justify-content: center;">✔ Enroll & Submit Data</button>
                            </div>
                        </form>
                    </div>

                    <!-- Right Column: Student Logs -->
                    <div class="white-card">
                        <div class="table-header">
                            <h3>☑ Enrolled Subjects & Details</h3>
                        </div>
                        <table style="margin-top: 20px;">
                            <thead>
                                <tr>
                                    <th>SEMESTER</th>
                                    <th>COURSE NAME</th>
                                    <th>MARKS</th>
                                    <th>STATUS</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="mark" items="${marks}">
                                    <tr>
                                        <td>${mark.semester}</td>
                                        <td>${mark.subject}</td>
                                        <td style="font-weight: 500;">${mark.marks}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${mark.hwStatus == 'Completed'}"><span class="badge badge-green">Completed</span></c:when>
                                                <c:otherwise><span class="badge badge-red">Pending</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty marks}">
                                    <tr><td colspan="4" style="text-align:center; padding: 20px; color: var(--text-muted);">No records found.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>
        </div>
    </div>
</body>
</html>
