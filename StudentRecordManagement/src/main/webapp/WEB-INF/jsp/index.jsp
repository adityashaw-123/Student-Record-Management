<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Welcome Portal</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    <style>
        .portal-wrapper {
            background: linear-gradient(135deg, #10b981 0%, #3b82f6 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Inter', sans-serif;
            padding: 20px;
        }
        .portal-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 40px;
            max-width: 800px;
            width: 100%;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            text-align: center;
        }
        .portal-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-top: 30px;
        }
        .portal-col {
            background: #f9fafb;
            padding: 30px;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
        }
        .btn-portal {
            display: block;
            width: 100%;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 8px;
            font-weight: 600;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s ease;
        }
        .btn-student {
            background: #3b82f6;
            color: white;
            border: 2px solid #3b82f6;
        }
        .btn-student:hover { background: #2563eb; transform: translateY(-2px); }
        .btn-student-outline {
            background: transparent;
            color: #3b82f6;
            border: 2px solid #3b82f6;
        }
        .btn-student-outline:hover { background: #eff6ff; }
        
        .btn-teacher {
            background: #10b981;
            color: white;
            border: 2px solid #10b981;
        }
        .btn-teacher:hover { background: #059669; transform: translateY(-2px); }
        .btn-teacher-outline {
            background: transparent;
            color: #10b981;
            border: 2px solid #10b981;
        }
        .btn-teacher-outline:hover { background: #ecfdf5; }
    </style>
</head>
<body>
    <div class="portal-wrapper">
        <div class="portal-card">
            <h1 style="font-size: 2.5rem; color: #1f2937; margin-bottom: 10px;">🎓 The SMS Portal</h1>
            <p style="color: #6b7280; font-size: 1.1rem;">Please select your designated portal to continue.</p>
            
            <div class="portal-grid">
                <!-- Teacher Side -->
                <div class="portal-col">
                    <h2 style="color: #10b981; margin-bottom: 20px;">🏫 Teacher Portal</h2>
                    <p style="color: #6b7280; font-size: 0.9rem; margin-bottom: 25px;">Manage students, deploy notices, and track course enrollments.</p>
                    <a href="${pageContext.request.contextPath}/login?role=ADMIN" class="btn-portal btn-teacher">Login as Teacher</a>
                    <a href="${pageContext.request.contextPath}/register?role=ADMIN" class="btn-portal btn-teacher-outline">Register as Teacher</a>
                </div>

                <!-- Student Side -->
                <div class="portal-col">
                    <h2 style="color: #3b82f6; margin-bottom: 20px;">👨‍🎓 Student Portal</h2>
                    <p style="color: #6b7280; font-size: 0.9rem; margin-bottom: 25px;">Access your CGPA, view attendance, and enroll in new technical courses.</p>
                    <a href="${pageContext.request.contextPath}/login?role=STUDENT" class="btn-portal btn-student">Login as Student</a>
                    <a href="${pageContext.request.contextPath}/register?role=STUDENT" class="btn-portal btn-student-outline">Register as Student</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
