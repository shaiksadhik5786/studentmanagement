<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <style>
        body { margin: 0; font-family: Arial, sans-serif; background: #f4f6f9; }
        header { background: #2c3e50; color: #fff; padding: 15px; display: flex; justify-content: space-between; align-items: center; }
        header h1 { margin: 0; font-size: 22px; }
        header .role { font-weight: bold; font-size: 16px; }
        header a { color: #fff; text-decoration: none; margin-left: 20px; }
        .container { display: flex; height: calc(100vh - 60px); }
        nav { width: 200px; background: #34495e; color: #fff; display: flex; flex-direction: column; padding-top: 20px; }
        nav a { padding: 12px 20px; text-decoration: none; color: #fff; transition: background 0.3s; }
        nav a:hover, nav a.active { background: #2c3e50; }
        main { flex: 1; padding: 20px; }
        .section { margin-bottom: 30px; }
        .section h2 { margin-bottom: 15px; color: #2c3e50; }
        table { width: 100%; border-collapse: collapse; background: #fff; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        table th, table td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        table th { background: #34495e; color: #fff; }
        .btn { padding: 6px 12px; background: #2c3e50; color: #fff; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; }
        .btn:hover { background: #1a252f; }
        .message { margin-top: 15px; font-weight: bold; }
        .error { color: red; }
        .success { color: green; }
    </style>
</head>
<body>
<header>
    <h1>Student - Management System</h1>
    <div>
        <span class="role">STUDENT</span>
        <a href="logout">Logout</a>
    </div>
</header>

<div class="container">
    <nav>
        <a href="#" class="active" onclick="showSection(event, 'dashboard')">Dashboard</a>
        <a href="#" onclick="showSection(event, 'courses')">My Courses</a>
        <a href="#" onclick="showSection(event, 'assignments')">Assignments</a>
        <a href="#" onclick="showSection(event, 'grades')">Grades</a>
        <a href="#" onclick="showSection(event, 'changePassword')">Change Password</a>
    </nav>

    <main>
        <!-- Dashboard Section -->
        <div id="dashboard" class="section">
            <h2>Welcome, ${student.firstName} ${student.lastName}</h2>
            <p>Email: ${student.email}</p>
            
            <h3>Register in a New Course</h3>
            <form action="/registerCourse" method="post">
                <label for="course">Select Course:</label>
                <select name="courseId" id="course">
                    <c:forEach var="course" items="${allCourses}">
                        <c:set var="alreadyRegistered" value="false"/>
                        <c:forEach var="detail" items="${courses}">
                            <c:if test="${detail.course.id == course.id}">
                                <c:set var="alreadyRegistered" value="true"/>
                            </c:if>
                        </c:forEach>
                        <c:choose>
                            <c:when test="${alreadyRegistered}">
                                <option value="${course.id}" disabled>
                                    ${course.name} - Already Registered
                                </option>
                            </c:when>
                            <c:otherwise>
                                <option value="${course.id}">
                                    ${course.name} - ${course.teacher.firstName} ${course.teacher.lastName}
                                </option>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                </select>
                <button type="submit" class="btn">Register</button>
            </form>
        </div>

        <!-- Courses Section -->
        <div id="courses" class="section" style="display:none;">
            <h2>Enrolled Courses</h2>
            <table>
                <tr>
                    <th>Course Name</th>
                    <th>Teacher</th>
                </tr>
                <c:forEach var="detail" items="${courses}">
                    <tr>
                        <td>${detail.course.name}</td>
                        <td>${detail.course.teacher.firstName} ${detail.course.teacher.lastName}</td>
                    </tr>
                </c:forEach>
            </table>
        </div>

        <!-- Assignments Section -->
        <div id="assignments" class="section" style="display:none;">
            <h2>Assignments</h2>
            <table>
                <tr>
                    <th>Course</th>
                    <th>Assignment</th>
                    <th>Action</th>
                </tr>
                <c:forEach var="detail" items="${courses}">
                    <c:forEach var="assignmentDetail" items="${detail.assignmentDetails}">
                        <tr>
                            <td>${detail.course.name}</td>
                            <td>${assignmentDetail.assignment.name}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${assignmentDetail.isDone == 0}">
                                        <form action="/completeAssignment" method="post" style="display:inline;">
                                            <input type="hidden" name="assignmentDetailId" value="${assignmentDetail.id}" />
                                            <button type="submit" class="btn">Attempt</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn" disabled>Completed</button>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </c:forEach>
            </table>
        </div>

        <!-- Grades Section -->
        <div id="grades" class="section" style="display:none;">
            <h2>Grades</h2>
            <table>
                <tr>
                    <th>Course</th>
                    <th>Grade One</th>
                    <th>Grade Two</th>
                    <th>Grade Three</th>
                </tr>
                <c:forEach var="detail" items="${courses}">
                    <c:set var="allDone" value="true"/>
                    <c:forEach var="assignmentDetail" items="${detail.assignmentDetails}">
                        <c:if test="${assignmentDetail.isDone == 0}">
                            <c:set var="allDone" value="false"/>
                        </c:if>
                    </c:forEach>

                    <c:if test="${allDone}">
                        <tr>
                            <td>${detail.course.name}</td>
                            <td>${detail.gradeDetails.gradeOne}</td>
                            <td>${detail.gradeDetails.gradeTwo}</td>
                            <td>${detail.gradeDetails.gradeThree}</td>
                        </tr>
                    </c:if>
                </c:forEach>
            </table>
        </div>

        <!-- Change Password Section -->
        <div id="changePassword" class="section" style="display:none;">
            <h2>Change Password</h2>
            <form action="/changePassword" method="post">
                <label for="currentPassword">Current Password:</label>
                <input type="password" id="currentPassword" name="currentPassword" required />

                <label for="newPassword">New Password:</label>
                <input type="password" id="newPassword" name="newPassword" required />

                <button type="submit" class="btn">Update Password</button>
            </form>

            <!-- Show success or error messages -->
            <c:if test="${not empty error}">
                <div class="message error">${error}</div>
            </c:if>
            <c:if test="${not empty message}">
                <div class="message success">${message}</div>
            </c:if>
        </div>
    </main>
</div>

<script>
    function showSection(event, sectionId) {
        document.querySelectorAll('main .section').forEach(sec => {
            sec.style.display = 'none';
        });
        document.getElementById(sectionId).style.display = 'block';
        document.querySelectorAll('nav a').forEach(link => {
            link.classList.remove('active');
        });
        event.target.classList.add('active');
    }
</script>
</body>
</html>
