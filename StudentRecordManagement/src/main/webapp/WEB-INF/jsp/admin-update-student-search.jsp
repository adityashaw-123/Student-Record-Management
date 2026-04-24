<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Target Student</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .search-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 40px auto;
            border-top: 4px solid var(--primary);
        }
    </style>
</head>
<body>
    <div class="admin-layout">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="sidebar-header">👨‍🏫 Teacher Portal</div>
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

        <div class="main-wrapper">
            <div class="topbar">
                <div class="menu-toggle">☰</div>
                <div class="user-profile" style="cursor: pointer;" onclick="alert('Email: ${loggedInUser.email}')">👤 ${loggedInUser.email} ▾</div>
            </div>

            <div class="content-area">
                <% if (request.getParameter("error") != null) { %>
                    <div class="error" style="max-width: 600px; margin: 0 auto 20px;">No student matches the provided Branch, Year, and Roll Number combination.</div>
                <% } %>
                
                <div class="search-card">
                    <h2 style="margin-bottom: 5px; color: var(--text-dark);">Update Student Records</h2>
                    <p style="color: var(--text-muted); margin-bottom: 25px; font-size: 0.9rem;">Target specific students by providing their exact academic identifiers.</p>
                    
                    <form action="${pageContext.request.contextPath}/admin/update-student/search/execute" method="post">
                        <!-- Branch -->
                        <div class="form-group" style="margin-bottom: 15px;">
                            <label>Branch / Core Course</label>
                            <select name="course" class="form-control" required style="border: 1px solid #ddd;">
                                <option value="">Select Branch...</option>
                                <option value="Computer Engineering">Computer Engineering</option>
                                <option value="IT">IT</option>
                                <option value="AIDS">AIDS</option>
                                <option value="AIML">AIML</option>
                                <option value="Computer Science">B.SC Computer Science</option>
                            </select>
                        </div>
                        
                        <!-- Year -->
                        <div class="form-group" style="margin-bottom: 15px;">
                            <label>Academic Year</label>
                            <select name="year" class="form-control" required style="border: 1px solid #ddd;">
                                <option value="">Select Year...</option>
                                <option value="First">First Year</option>
                                <option value="Second">Second Year</option>
                                <option value="Third">Third Year</option>
                                <option value="Fourth">Fourth Year</option>
                            </select>
                        </div>

                        <!-- Roll No -->
                        <div class="form-group" style="margin-bottom: 25px;">
                            <label>University Roll Number</label>
                            <input type="text" name="rollNo" class="form-control" placeholder="e.g. 101" required style="border: 1px solid #ddd;">
                        </div>

                        <button type="submit" class="btn" style="width: 100%; background: var(--primary); color: white; border: none; padding: 12px; font-size: 1.05rem;">Search & Update</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
