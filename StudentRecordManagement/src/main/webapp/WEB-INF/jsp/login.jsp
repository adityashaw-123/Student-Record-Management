<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SMS | Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
</head>
<body>
    <div class="auth-wrapper">
        <div class="auth-box">
            <div class="auth-header">
                <h2>🎓 SMS</h2>
                <p>Student Management System</p>
            </div>
            
            <div class="auth-body">
                <h3>Welcome Back, ${roleType == 'ADMIN' ? 'Teacher' : (roleType == 'STUDENT' ? 'Student' : '')}</h3>
                
                <% if (request.getParameter("registered") != null) { %>
                    <div class="success">Registration verified. Proceed to login.</div>
                <% } %>
                <c:if test="${not empty error}">
                    <div class="error">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group">
                        <label>USERNAME / EMAIL</label>
                        <input type="email" name="email" class="form-control" placeholder="✉ Admin / Student Email" required>
                    </div>
                    
                    <div class="form-group">
                        <label>PASSWORD</label>
                        <input type="password" name="password" class="form-control" placeholder="🔒 ••••••••" required>
                    </div>
                    

                    <c:if test="${not empty roleType}">
                        <input type="hidden" name="role" value="${roleType}">
                    </c:if>
                    <c:if test="${empty roleType}">
                        <div class="form-group">
                            <label>ROLE SELECTION</label>
                            <select name="role" class="form-control">
                                <option value="ADMIN">Teacher</option>
                                <option value="STUDENT">Student</option>
                            </select>
                        </div>
                    </c:if>
                    
                    <button type="submit" class="auth-btn" style="margin-top: 10px;">Login</button>
                </form>
                
                <div class="auth-link">
                    Don't have an account? <a href="${pageContext.request.contextPath}/register<c:if test="${not empty roleType}">?role=${roleType}</c:if>">Sign Up</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
