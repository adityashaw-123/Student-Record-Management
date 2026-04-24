<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Enrolled Students</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
</head>
<body>
    <div class="admin-layout">
        <div class="sidebar">
            <div class="sidebar-header">👨‍🏫 Teacher Portal</div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard Main</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/update-student/search">Target Student Search</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/enrollments/list" class="active">Enrolled Students</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/notices">Notice Board</a></li>
            </ul>
            <div style="margin-top: 50px; text-align: center;">
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger" style="width: 80%;">Logout</a>
            </div>
        </div>

        <div class="main-wrapper">
            <div class="topbar">
                <div class="menu-toggle">☰</div>
                <div class="user-profile" style="cursor: pointer;" onclick="alert('Email: ${loggedInUser.email}')">👤 ${loggedInUser.email} ▾</div>
            </div>

            <div class="content-area">
                <h2 style="margin-bottom: 25px; font-weight: 500; font-size: 1.6rem;">Enrolled Students Filter</h2>

                <div class="white-card" style="margin-bottom: 20px; border-top: 4px solid #10b981;">
                    <form action="${pageContext.request.contextPath}/admin/enrollments/list" method="get" style="display: flex; gap: 15px; align-items: flex-end;">
                        <div class="form-group" style="flex: 1;">
                            <label>Filter by Course</label>
                            <select name="courseId" class="form-control" style="border: 1px solid #ddd;" required>
                                <option value="" disabled selected>-- Select a Technical Course --</option>
                                <c:forEach var="course" items="${courses}">
                                    <option value="${course.id}" ${selectedCourseId == course.id ? 'selected' : ''}>${course.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary" style="padding: 12px 25px;">Filter Data</button>
                    </form>
                </div>

                <c:if test="${enrollments != null}">
                    <div class="white-card">
                        <div class="table-header">
                            <h3>📋 Enrollment Roster</h3>
                        </div>
                        
                        <table>
                            <thead>
                                <tr>
                                    <th>ENROLLMENT ID</th>
                                    <th>STUDENT NAME</th>
                                    <th>EMAIL</th>
                                    <th>DATE RECORDED</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="enrollment" items="${enrollments}">
                                    <tr>
                                        <td><span class="badge badge-gray">#${enrollment.id}</span></td>
                                        <td style="font-weight: 500;">${enrollment.student.name}</td>
                                        <td>${enrollment.student.user.email}</td>
                                        <td style="color: #6b7280; font-size: 0.9rem;">${enrollment.enrollmentDate.toLocalDate()}</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty enrollments}">
                                    <tr><td colspan="4" style="text-align:center; padding: 40px; color: #6b7280;">No students enrolled in this course yet.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>
