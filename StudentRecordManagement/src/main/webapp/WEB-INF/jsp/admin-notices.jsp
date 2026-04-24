<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Notice Board</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .notice-card {
            background: white; border: 1px solid #ddd; padding: 20px; border-radius: 8px; margin-bottom: 15px; border-left: 4px solid var(--primary);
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
                <li><a href="${pageContext.request.contextPath}/admin/update-student/search">Target Student Search</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/enrollments/list">Enrolled Students</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/notices" class="active">Notice Board</a></li>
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
                <div class="split-grid" style="grid-template-columns: 1fr 2fr;">
                    
                    <!-- Form -->
                    <div class="white-card">
                        <h3>📣 Broadcast Notice</h3>
                        <form action="${pageContext.request.contextPath}/admin/notices/save" method="post" style="margin-top: 15px;">
                            <div class="form-group" style="margin-bottom: 15px;">
                                <label>Notice Title</label>
                                <input type="text" name="title" class="form-control" border="1px solid #ddd" required>
                            </div>
                            <div class="form-group" style="margin-bottom: 15px;">
                                <label>Notice Message</label>
                                <textarea name="content" class="form-control" rows="5" required style="border: 1px solid #ddd;"></textarea>
                            </div>
                            <button type="submit" class="btn" style="width: 100%; background: #3b82f6; color: white;">Pin Notice</button>
                        </form>
                    </div>

                    <!-- Notice List -->
                    <div class="white-card">
                        <h3>📌 Active Notices</h3>
                        <div style="margin-top: 15px; max-height: 500px; overflow-y: auto;">
                            <c:forEach var="notice" items="${notices}">
                                <div class="notice-card">
                                    <h4 style="margin: 0 0 5px 0;">${notice.title}</h4>
                                    <p style="color: #6b7280; font-size: 0.85rem; margin-bottom: 10px;">🕒 ${notice.publishDate.toLocalDate()}</p>
                                    <p style="margin: 0; line-height: 1.5;">${notice.content}</p>
                                </div>
                            </c:forEach>
                            <c:if test="${empty notices}">
                                <p style="color: #999; text-align: center; padding: 20px;">No notices published yet.</p>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
