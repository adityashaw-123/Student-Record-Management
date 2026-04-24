<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>SMS | Admin Dashboard</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
        </head>

        <body>

            <div class="admin-layout">

                <!-- Sidebar Navigation -->
                <div class="sidebar">
                    <div class="sidebar-header">
                        🎓 SMS Admin
                    </div>
                    <ul class="sidebar-menu">
                        <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard
                                Main</a></li>
                        <li><a href="${pageContext.request.contextPath}/admin/update-student/search">Target Student
                                Search</a></li>
                        <li><a href="${pageContext.request.contextPath}/admin/enrollments/list">Enrolled Students</a>
                        </li>
                        <li><a href="${pageContext.request.contextPath}/admin/notices">Notice Board</a></li>
                    </ul>
                    <div style="margin-top: 50px; text-align: center;">
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger"
                            style="width: 80%;">Logout</a>
                    </div>
                </div>

                <!-- Main Content Wrapper -->
                <div class="main-wrapper">

                    <!-- Top Navigation -->
                    <div class="topbar">
                        <div class="menu-toggle">☰</div>
                        <div class="user-profile">
                            👤 Admin User ▾
                        </div>
                    </div>

                    <!-- Scrollable Content Area -->
                    <div class="content-area">
                        <h2 style="margin-bottom: 25px; font-weight: 500; font-size: 1.6rem;">Dashboard</h2>

                        <% if (request.getParameter("deleted") !=null) { %>
                            <div class="success">Student record deleted successfully.</div>
                            <% } %>
                                <% if (request.getParameter("marksAdded") !=null) { %>
                                    <div class="success">Record successfully updated.</div>
                                    <% } %>
                                        <% if (request.getParameter("studentUpdated") !=null) { %>
                                            <div class="success">Student details updated successfully.</div>
                                            <% } %>
                                                <% if (request.getParameter("studentAdded") !=null) { %>
                                                    <div class="success">New student registered successfully.</div>
                                                    <% } %>

                                                        <!-- Dashboard Summaries -->
                                                        <div class="summary-grid">
                                                            <div class="summary-card card-blue">
                                                                <h4>Total Students</h4>
                                                                <p class="number">${students.size()}</p>
                                                            </div>
                                                            <div class="summary-card card-green">
                                                                <h4>Active Terms</h4>
                                                                <p class="number">8</p>
                                                            </div>
                                                            <div class="summary-card card-cyan">
                                                                <h4>Top Enrollment</h4>
                                                                <p class="number">Engineering</p>
                                                            </div>
                                                            <div class="summary-card card-gray">
                                                                <h4>New This Month</h4>
                                                                <p class="number">${students.size()}</p>
                                                            </div>
                                                        </div>

                                                        <!-- Data Table -->
                                                        <div class="white-card">
                                                            <div class="table-header">
                                                                <h3>📅 Student Records</h3>
                                                                <input type="text" id="searchInput" class="form-control"
                                                                    style="width: 300px; padding: 8px 15px;"
                                                                    placeholder="Search student..."
                                                                    onkeyup="filterTable()">
                                                            </div>

                                                            <table id="studentTable">
                                                                <thead>
                                                                    <tr>
                                                                        <th># ID</th>
                                                                        <th>STUDENT NAME</th>
                                                                        <th>EMAIL</th>
                                                                        <th>COURSES COUNT</th>
                                                                        <th>TOTAL FEE</th>
                                                                        <th>ACTIONS</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <c:forEach var="dto" items="${students}">
                                                                        <tr>
                                                                            <td><span
                                                                                    class="badge badge-blue">ID-${dto.student.id}</span>
                                                                            </td>
                                                                            <td style="font-weight: 500;">
                                                                                ${dto.student.name}</td>
                                                                            <td>${dto.student.user.email}</td>
                                                                            <td><span
                                                                                    class="badge badge-gray">${dto.coursesCount}</span>
                                                                            </td>
                                                                            <td style="font-weight: 600;">Rs.
                                                                                ${dto.totalFee}</td>
                                                                            <td>
                                                                                <a href="${pageContext.request.contextPath}/admin/student/${dto.student.id}"
                                                                                    class="btn btn-cyan"
                                                                                    style="margin-right: 5px;">👁
                                                                                    View</a>
                                                                                <a href="${pageContext.request.contextPath}/admin/edit-student/${dto.student.id}"
                                                                                    class="btn btn-outline"
                                                                                    style="margin-right: 5px;">✏
                                                                                    Edit</a>
                                                                                <form
                                                                                    action="${pageContext.request.contextPath}/admin/delete-student"
                                                                                    method="post"
                                                                                    style="display:inline;"
                                                                                    onsubmit="return confirm('DANGER: Delete student ${dto.student.name} permanently?');">
                                                                                    <input type="hidden" name="id"
                                                                                        value="${dto.student.id}">
                                                                                    <button type="submit"
                                                                                        class="btn btn-danger">✖</button>
                                                                                </form>
                                                                            </td>
                                                                        </tr>
                                                                    </c:forEach>
                                                                    <c:if test="${empty students}">
                                                                        <tr>
                                                                            <td colspan="5"
                                                                                style="text-align:center; padding: 40px; color: var(--text-muted);">
                                                                                No student records found.</td>
                                                                        </tr>
                                                                    </c:if>
                                                                </tbody>
                                                            </table>
                                                        </div>

                    </div>
                </div>
            </div>

            <script>
                function filterTable() {
                    let filter = document.getElementById("searchInput").value.toUpperCase();
                    let tr = document.getElementById("studentTable").getElementsByTagName("tr");
                    for (let i = 1; i < tr.length; i++) {
                        let textContent = tr[i].textContent || tr[i].innerText;
                        if (textContent.toUpperCase().indexOf(filter) > -1) {
                            tr[i].style.display = "";
                        } else {
                            tr[i].style.display = "none";
                        }
                    }
                }
            </script>
        </body>

        </html>