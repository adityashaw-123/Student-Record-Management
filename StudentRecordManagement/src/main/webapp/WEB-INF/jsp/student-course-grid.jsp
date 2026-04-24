<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Course Catalog</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .course-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }
        .course-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
            transition: transform 0.2s, box-shadow 0.2s;
            display: flex;
            flex-direction: column;
        }
        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.15);
        }
        .course-img {
            background: linear-gradient(135deg, #1f2937, #4b5563);
            height: 140px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: rgba(255,255,255,0.2);
            font-size: 4rem;
        }
        .course-body { padding: 20px; flex: 1; display: flex; flex-direction: column; }
        .course-title { font-size: 1.15rem; font-weight: 600; color: #1f2937; margin-bottom: 10px; }
        .course-price { font-size: 1.4rem; font-weight: 700; color: #10b981; margin-bottom: 20px; }
        .course-price span { font-size: 0.9rem; color: #6b7280; font-weight: 400; }
        .btn-enroll {
            margin-top: auto;
            text-align: center;
            padding: 10px;
            background: #3b82f6;
            color: white;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
        }
        .btn-enroll:hover { background: #2563eb; }
    </style>
</head>
<body>
    <div class="admin-layout">
        <div class="sidebar">
            <div class="sidebar-header">👨‍🎓 SMS System</div>
            <ul class="sidebar-menu">
                <li><a href="${pageContext.request.contextPath}/student/dashboard">View My Info</a></li>
                <li><a href="${pageContext.request.contextPath}/student/courses" class="active">Enroll Into Course</a></li>
            </ul>
            <div style="margin-top: 50px; text-align: center;">
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger" style="width: 80%;">Logout</a>
            </div>
        </div>

        <div class="main-wrapper">
            <div class="topbar">
                <div class="menu-toggle">☰</div>
                <div class="user-profile" style="cursor: pointer;" onclick="alert('Name: ${student.name}\\nEmail: ${student.user.email}\\nBranch: ${student.course}')">👤 ${student.name} ▾</div>
            </div>

            <div class="content-area">
                <h2 style="margin-bottom: 10px; font-weight: 500; font-size: 1.8rem;">Technical Course Catalog</h2>
                <p style="color: #6b7280; font-size: 1rem; margin-bottom: 30px;">Upgrade your skills with our premium certifications.</p>

                <div class="course-grid">
                    <c:forEach var="course" items="${availableCourses}">
                        <div class="course-card">
                            <div class="course-img">💻</div>
                            <div class="course-body">
                                <div class="course-title">${course.name}</div>
                                <div class="course-price">₹${course.fee} <span>/ lifetime access</span></div>
                                <a href="${pageContext.request.contextPath}/student/payment?courseId=${course.id}" class="btn-enroll">Buy & Enroll</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <c:if test="${empty availableCourses}">
                    <div style="text-align: center; padding: 50px; background: white; border-radius: 12px; margin-top: 30px;">
                        <h3 style="color: #6b7280;">You have successfully enrolled in every available course!</h3>
                    </div>
                </c:if>
                
            </div>
        </div>
    </div>
</body>
</html>
