<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Student Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .styled-select {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: none;
            margin-bottom: 15px;
            color: #374151;
            font-weight: 500;
        }
        .course-card {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }
        .stat-banner {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 25px;
        }
        .stat-box {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            text-align: center;
            border-top: 4px solid var(--primary);
        }
        .stat-value {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--text-dark);
        }
        .stat-label {
            color: var(--text-muted);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 5px;
        }
    </style>
</head>
<body>

    <div class="admin-layout">
        
        <!-- Sidebar Navigation -->
        <div class="sidebar">
            <div class="sidebar-header">
                🎓 SMS System
            </div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/student/dashboard" class="active">View My Info</a></li>
                <li><a href="${pageContext.request.contextPath}/student/courses">Enroll Into Course</a></li>
            </ul>
            <div style="margin-top: 50px; text-align: center;">
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger" style="width: 80%;">Logout</a>
            </div>
        </div>

        <!-- Main Content Wrapper -->
        <div class="main-wrapper">
            
            <div class="topbar">
                <div class="menu-toggle">☰</div>
                <div class="user-profile" style="cursor: pointer;" onclick="alert('Name: ${student.name}\\nEmail: ${student.user.email}\\nBranch: ${student.course}')">👤 ${student.name} ▾</div>
            </div>

            <div class="content-area">
                
                <% if (request.getParameter("profileUpdated") != null) { %>
                    <div class="success" style="margin-bottom:20px;">Profile updated successfully.</div>
                <% } %>
                <% if (request.getParameter("courseEnrolled") != null) { %>
                    <div class="success" style="margin-bottom:20px; background:#dcfce7; color:#166534; border:1px solid #bbf7d0;">Successfully enrolled in course!</div>
                <% } %>

                <h2 style="margin-bottom: 25px; font-weight: 500; font-size: 1.8rem;">Student Dashboard</h2>

                <!-- Top Stats -->
                <div class="stat-banner">
                    <div class="stat-box">
                        <div class="stat-value">#${student.rollNo}</div>
                        <div class="stat-label">University Roll No</div>
                    </div>
                    <div class="stat-box">
                        <div class="stat-value">${student.course}</div>
                        <div class="stat-label">Core Degree Stream</div>
                    </div>
                    <div class="stat-box">
                        <div class="stat-value">${myEnrollments.size()}</div>
                        <div class="stat-label">Active Electives Enrolled</div>
                    </div>
                </div>

                <div class="split-grid" style="grid-template-columns: 2fr 1fr;">
                    
                    <!-- Left Column: Main Data -->
                    <div style="display: flex; flex-direction: column; gap: 25px;">
                        
                        <!-- My Enrolled Courses -->
                        <div class="white-card">
                            <div class="table-header">
                                <h3>📚 Active Course Enrollments</h3>
                            </div>
                            <div style="margin-top: 15px;">
                                <c:forEach var="enrollment" items="${myEnrollments}">
                                    <div class="course-card">
                                        <div>
                                            <h4 style="margin: 0; color: var(--primary);">${enrollment.course.name}</h4>
                                            <span style="font-size: 0.85rem; color: #6b7280;">Enrolled: ${enrollment.enrollmentDate.toLocalDate()}</span>
                                        </div>
                                        <div style="font-weight: 600; background: #e5e7eb; padding: 5px 12px; border-radius: 20px; font-size: 0.9rem;">
                                            Rs. ${enrollment.course.fee}
                                        </div>
                                    </div>
                                </c:forEach>
                                <c:if test="${empty myEnrollments}">
                                    <div style="padding: 20px; text-align: center; color: var(--text-muted);">You haven't enrolled in any external courses yet.</div>
                                </c:if>
                            </div>
                        </div>

                        <!-- Academic Grades -->
                        <div class="white-card">
                            <div class="table-header">
                                <h3>🎓 Academic Performance</h3>
                            </div>
                            <table style="margin-top: 15px;">
                                <thead>
                                    <tr>
                                        <th>SEMESTER</th>
                                        <th>SUBJECT</th>
                                        <th>SCORE</th>
                                        <th>STATUS</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="mark" items="${marks}">
                                        <tr>
                                            <td>${mark.semester}</td>
                                            <td style="font-weight: 500;">${mark.subject}</td>
                                            <td style="font-weight: 600; color: var(--primary);">${mark.marks} / 100</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${mark.hwStatus == 'Completed'}"><span class="badge badge-green">Passed</span></c:when>
                                                    <c:otherwise><span class="badge badge-red">Pending</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty marks}">
                                        <tr><td colspan="4" style="text-align:center; padding: 40px; color: var(--text-muted);">No academic records assigned yet.</td></tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>

                    </div>

                    <!-- Right Column: Actions -->
                    <div style="display: flex; flex-direction: column; gap: 25px;">
                        
                        <!-- Notice Board -->
                        <div class="white-card" style="border: none; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);">
                            <div class="table-header" style="margin-bottom: 15px; padding-bottom: 10px;">
                                <h3 style="margin: 0;">📣 University Notices</h3>
                            </div>
                            <div style="max-height: 300px; overflow-y: auto;">
                                <c:forEach var="notice" items="${notices}">
                                    <div style="background: #fef3c7; border-left: 4px solid #f59e0b; padding: 10px; margin-bottom: 10px; border-radius: 4px;">
                                        <h4 style="margin:0 0 5px 0;">${notice.title}</h4>
                                        <p style="font-size: 0.8rem; margin:0; color: #4b5563;">${notice.content}</p>
                                    </div>
                                </c:forEach>
                                <c:if test="${empty notices}">
                                    <p style="color: #9ca3af; text-align: center; font-size: 0.9rem;">No active notices.</p>
                                </c:if>
                            </div>
                        </div>

                        <!-- Profile Settings -->
                        <div class="white-card">
                            <div class="table-header" style="margin-bottom: 15px;">
                                <h3>⚙ Account Settings</h3>
                            </div>
                            <div style="background: var(--bg-light); border-radius: 8px; padding: 15px; border: 1px solid var(--border-color); margin-bottom: 15px;">
                                <p style="margin: 5px 0; color: var(--text-muted); font-size:0.85rem;">LEGAL NAME</p>
                                <p style="margin: 0; font-weight: 500;">${student.name}</p>
                            </div>
                            <form action="${pageContext.request.contextPath}/student/update-profile" method="post">
                                <div class="form-group">
                                    <label>Registered Email Address</label>
                                    <input type="email" name="email" class="form-control" value="${student.user.email}" required style="border: 1px solid #ddd; background: #f9fafb;">
                                </div>
                                <button type="submit" class="btn" style="width: 100%; margin-top: 10px; background: #3b82f6; color: white; border: none;">Update Contact Info</button>
                            </form>
                        </div>

                    </div>
                </div>

            </div>
        </div>
    </div>
</body>
</html>
