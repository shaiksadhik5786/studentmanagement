<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Teacher Dashboard</title>
    <style>
        body { margin:0; font-family: Arial; }
        header { background:#2c3e50; color:#fff; padding:15px; display:flex; justify-content:space-between; }
        .sidebar { width:200px; background:#34495e; color:#fff; height:100vh; float:left; display:flex; flex-direction:column; }
        .sidebar a { padding:15px; text-decoration:none; color:#fff; cursor:pointer; }
        .sidebar a:hover { background:#1abc9c; }
        .content { margin-left:200px; padding:20px; }
        section { display:none; }
        section.active { display:block; }
        table { border-collapse: collapse; width: 100%; margin-top:10px; }
        th, td { border:1px solid #ccc; padding:8px; text-align:left; }
        form { margin-top:10px; }
        form input, form select { margin:6px 0; padding:6px; width:250px; }
        form button { padding:6px 12px; background:#1abc9c; border:none; color:#fff; cursor:pointer; border-radius:4px; }
        form button:hover { background:#16a085; }
    </style>
    <script>
        function showSection(id) {
            document.querySelectorAll("section").forEach(sec => sec.classList.remove("active"));
            document.getElementById(id).classList.add("active");
        }
        window.onload = function() {
            showSection("courses"); // default view
        }
    </script>
</head>
<body>
<header>
    <h2>Teacher Dashboard</h2>
    <span>
        TEACHER 
        <a href="teacherlogout" style="margin-left:20px; color:white; text-decoration:none; background:black; padding:6px 12px; border-radius:4px;">
            Logout
        </a>
    </span>
</header>

<div class="sidebar">
    <a onclick="showSection('courses')">My Courses</a>
    <a onclick="showSection('assignments')">Assignments</a>
    <a onclick="showSection('grades')">Grades</a>
</div>

<div class="content">
    <!-- Courses -->
    <section id="courses">
        <h3>My Courses</h3>
        <table>
            <tr><th>Code</th><th>Name</th><th>Students</th></tr>
            <c:forEach var="c" items="${courses}">
                <tr>
                    <td>${c.code}</td>
                    <td>${c.name}</td>
                    <td>
                        <ul>
                            <c:forEach var="scd" items="${studentCourseDetails}">
                                <c:if test="${scd.course.id == c.id}">
                                    <li>
                                        ${scd.student.firstName} ${scd.student.lastName} 
                                        (${scd.student.email})
                                    </li>
                                </c:if>
                            </c:forEach>
                        </ul>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <!-- Assignments -->
    <section id="assignments">
        <h3>Send Assignment to Course</h3>
        <form action="/sendAssignmentToCourse" method="post">
            <select name="courseId" required>
                <option value="">Select Course</option>
                <c:forEach var="c" items="${courses}">
                    <option value="${c.id}">${c.name}</option>
                </c:forEach>
            </select>
            <input type="text" name="name" placeholder="Assignment Name" required />
            <input type="text" name="description" placeholder="Description" required />
            <input type="date" name="dueDate" required />
            <button type="submit">Send Assignment</button>
        </form>

        <h3>Assignments</h3>
        <table>
            <tr><th>Course</th><th>Name</th><th>Description</th><th>Due Date</th></tr>
            <c:forEach var="a" items="${assignments}">
                <tr>
                    <td>
                        <c:choose>
                            <c:when test="${a.course != null}">${a.course.name}</c:when>
                            <c:otherwise>N/A</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${a.name}</td>
                    <td>${a.description}</td>
                    <td>${a.dueDate}</td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <!-- Grades -->
    <section id="grades">
        <h3>Add Grade</h3>
        <form action="/addgrade" method="post">
            <select name="studentCourseDetailsId" required>
                <option value="">Select Student</option>
                <c:forEach var="scd" items="${studentCourseDetails}">
                    <option value="${scd.id}">
                        ${scd.student.firstName} ${scd.student.lastName} - ${scd.course.name}
                    </option>
                </c:forEach>
            </select>
            <input type="number" name="gradeOne" placeholder="Grade One" />
            <input type="number" name="gradeTwo" placeholder="Grade Two" />
            <input type="number" name="gradeThree" placeholder="Grade Three" />
            <button type="submit">Save Grade</button>
        </form>

        <h3>Grades</h3>
        <table>
            <tr><th>Student</th><th>Course</th><th>Grade1</th><th>Grade2</th><th>Grade3</th></tr>
            <c:forEach var="scd" items="${studentCourseDetails}">
                <tr>
                    <td>${scd.student.firstName} ${scd.student.lastName}</td>
                    <td>${scd.course.name}</td>
                    <td>
                        <c:choose>
                            <c:when test="${scd.gradeDetails != null}">${scd.gradeDetails.gradeOne}</c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${scd.gradeDetails != null}">${scd.gradeDetails.gradeTwo}</c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${scd.gradeDetails != null}">${scd.gradeDetails.gradeThree}</c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>
</div>
</body>
</html>
