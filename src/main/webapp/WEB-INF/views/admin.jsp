<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body { margin:0; font-family: Arial; }
        header { background:#2c3e50; color:#fff; padding:15px; display:flex; justify-content:space-between; }
        .sidebar { width:200px; background:#34495e; color:#fff; height:100vh; float:left; display:flex; flex-direction:column; }
        .sidebar a { padding:15px; text-decoration:none; color:#fff; cursor:pointer; }
        .sidebar a:hover { background:#1abc9c; }
        .content { margin-left:200px; padding:20px; }
        section { display:none; }
        section.active { display:block; }
        h3 { color:#2c3e50; }
        table { border-collapse: collapse; width: 100%; margin-top:10px; }
        th, td { border:1px solid #ccc; padding:8px; text-align:left; }
        .card-container { display:flex; gap:20px; flex-wrap:wrap; }
        .card { width:200px; height:100px; background:#ecf0f1; border-radius:8px; text-align:center; padding:10px; cursor:pointer; display:flex; align-items:center; justify-content:center; }
        .card:hover { background:#bdc3c7; }
        form { margin-top:15px; }
        form input, form select { display:block; margin:8px 0; padding:6px; width:250px; }
        form button { padding:6px 12px; background:#1abc9c; border:none; color:#fff; cursor:pointer; border-radius:4px; }
        form button:hover { background:#16a085; }
        .inline-form { display:inline; }
    </style>
    <script>
        function showSection(id) {
            document.querySelectorAll("section").forEach(sec => sec.classList.remove("active"));
            document.getElementById(id).classList.add("active");
        }
        window.onload = function() {
            showSection("dashboard"); // default view
        }

        // Populate update form with student data
        function openUpdateForm(id, username, firstName, lastName, email) {
            document.getElementById("upd_id").value = id;
            document.getElementById("upd_username").value = username;
            document.getElementById("upd_firstName").value = firstName;
            document.getElementById("upd_lastName").value = lastName;
            document.getElementById("upd_email").value = email;
            showSection("updateStudent");
        }
        // Populate update form with teacher data
        function openUpdateTeacherForm(id, username, firstName, lastName, email) {
            document.getElementById("updt_id").value = id;
            document.getElementById("updt_username").value = username;
            document.getElementById("updt_firstName").value = firstName;
            document.getElementById("updt_lastName").value = lastName;
            document.getElementById("updt_email").value = email;
            showSection("updateTeacher");
        }

        // Populate update form with course data
        function openUpdateCourseForm(id, code, name, teacherId) {
            document.getElementById("updc_id").value = id;
            document.getElementById("updc_code").value = code;
            document.getElementById("updc_name").value = name;
            document.getElementById("updc_teacherId").value = teacherId;
            showSection("updateCourse");
        }
    </script>
</head>
<body>
<header>
    <h2>Student - Management System</h2>
    <span>
        ADMIN 
        <a href="adminlogout" style="margin-left:20px; color:white; text-decoration:none; background:black; padding:6px 12px; border-radius:4px;">
            Logout
        </a>
    </span>
</header>

<div class="sidebar">
    <a onclick="showSection('dashboard')">Dashboard</a>
    <a onclick="showSection('students')">Students</a>
    <a onclick="showSection('teachers')">Teachers</a>
    <a onclick="showSection('courses')">Courses</a>
    <a onclick="showSection('stats')">Statistics</a>
</div>

<div class="content">
    <!-- Dashboard -->
    <section id="dashboard">
        <h3>Quick Actions</h3>
        <div class="card-container">
            <div class="card" onclick="showSection('addCourse')">Add New Course</div>
            <div class="card" onclick="showSection('addStudent')">Add New Student</div>
            <div class="card" onclick="showSection('addTeacher')">Add New Teacher</div>
            <div class="card" onclick="showSection('updateDelete')">Update/Delete Records</div>
        </div>
    </section>

    <!-- Students -->
    <section id="students">
        <h3>All Students</h3>
        <table>
            <tr><th>S.No</th><th>Name</th><th>Email</th><th>Actions</th></tr>
            <c:forEach var="s" items="${students}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td>${s.username}</td>
                    <td>${s.email}</td>
                    <td>
                        <button type="button" onclick="openUpdateForm('${s.id}', '${s.username}', '${s.firstName}', '${s.lastName}', '${s.email}')">
                            Update
                        </button>
                        <form action="/deletestudent" method="post" class="inline-form">
                            <input type="hidden" name="id" value="${s.id}" />
                            <button type="submit" onclick="return confirm('Delete this student?');">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <!-- Teachers -->
    <section id="teachers">
        <h3>All Teachers</h3>
        <table>
            <tr><th>S.No</th><th>Name</th><th>Email</th><th>Actions</th></tr>
            <c:forEach var="t" items="${teachers}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td>${t.username}</td>
                    <td>${t.email}</td>
                    <td>
                        <button type="button" onclick="openUpdateTeacherForm('${t.id}', '${t.username}', '${t.firstName}', '${t.lastName}', '${t.email}')">Update</button>
                        <form action="/deleteteacher" method="post" class="inline-form">
                            <input type="hidden" name="id" value="${t.id}" />
                            <button type="submit" onclick="return confirm('Delete this Teacher?');">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <!-- Courses -->
    <section id="courses">
        <h3>All Courses</h3>
        <table>
            <tr><th>S.No</th><th>Course Code</th><th>Title</th><th>Actions</th></tr>
            <c:forEach var="c" items="${courses}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td>${c.code}</td>
                    <td>${c.name}</td>
                    <td>
                        <button type="button" onclick="openUpdateCourseForm('${c.id}', '${c.code}', '${c.name}', '${c.teacher.id}')">Update</button>
                        <form action="/deletecourse" method="post" class="inline-form">
                            <input type="hidden" name="id" value="${c.id}" />
                            <button type="submit" onclick="return confirm('Delete this course?');">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </section>

    <!-- Statistics -->
    <section id="stats">
        <h3>System Statistics</h3>
        <p>Total Students: ${totalStudents}</p>
        <p>Total Teachers: ${totalTeachers}</p>
        <p>Total Courses: ${totalCourses}</p>
    </section>

    <!-- Add Course Form -->
    <section id="addCourse">
        <h3>Add New Course</h3>
        <form action="/addcourse" method="post">
            <input type="text" name="code" placeholder="Course Code" required />
            <input type="text" name="name" placeholder="Course Name" required />
            <select name="teacherId" required>
                <option value="">Select Teacher</option>
                <c:forEach var="t" items="${teachers}">
                    <option value="${t.id}">${t.username}</option>
                </c:forEach>
            </select>
            <button type="submit">Save Course</button>
        </form>
    </section>

    <!-- Add Student Form -->
    <section id="addStudent">
        <h3>Add New Student</h3>
        <form action="/addstudent" method="post">
            <input type="text" name="username" placeholder="Username" required />
            <input type="text" name="firstName" placeholder="First Name" required />
            <input type="text" name="lastName" placeholder="Last Name" required />
            <input type="email" name="email" placeholder="Email" required />
            <input type="password" name="password" placeholder="Password" required />
            <button type="submit">Save Student</button>
        </form>
    </section>

    <!-- Add Teacher Form -->
    <section id="addTeacher">
        <h3>Add New Teacher</h3>
        <form action="addteacher" method="post">
            <input type="text" name="username" placeholder="Username" required />
            <input type="text" name="firstName" placeholder="First Name" required />
            <input type="text" name="lastName" placeholder="Last Name" required />
            <input type="email" name="email" placeholder="Email" required />
            <input type="password" name="password" placeholder="Password" required />
            <button type="submit">Save Teacher</button>
        </form>
    </section>

    <!-- Update Student Form (hidden until Update button clicked) -->
    <section id="updateStudent">
        <h3>Update Student</h3>
        <form action="/updatestudent" method="post">
            <input type="hidden" name="id" id="upd_id" />
            <input type="text" name="username" id="upd_username" placeholder="Username" required />
            <input type="text" name="firstName" id="upd_firstName" placeholder="First Name" required />
            <input type="text" name="lastName" id="upd_lastName" placeholder="Last Name" required />
            <input type="email" name="email" id="upd_email" placeholder="Email" required />
            <input type="password" name="password" id="upd_password" placeholder="Password" />
            <button type="submit">Update Student</button>
        </form>
    </section>

    <!-- Update Teacher Form -->
    <section id="updateTeacher">
        <h3>Update Teacher</h3>
        <form action="/updateteacher" method="post">
            <input type="hidden" name="id" id="updt_id" />
            <input type="text" name="username" id="updt_username" placeholder="Username" required />
            <input type="text" name="firstName" id="updt_firstName" placeholder="First Name" required />
            <input type="text" name="lastName" id="updt_lastName" placeholder="Last Name" required />
            <input type="email" name="email" id="updt_email" placeholder="Email" required />
            <input type="password" name="password" id="updt_password" placeholder="Password" />
            <button type="submit">Update Teacher</button>
        </form>
    </section>

    <!-- Update Course Form -->
    <section id="updateCourse">
        <h3>Update Course</h3>
        <form action="/updatecourse" method="post">
            <input type="hidden" name="id" id="updc_id" />
            <input type="text" name="code" id="updc_code" placeholder="Course Code" required />
            <input type="text" name="name" id="updc_name" placeholder="Course Name" required />
            <select name="teacherId" id="updc_teacherId" required>
                <option value="">Select Teacher</option>
                <c:forEach var="t" items="${teachers}">
                    <option value="${t.id}">${t.username}</option>
                </c:forEach>
            </select>
            <button type="submit">Update Course</button>
        </form>
    </section>

    <!-- Update/Delete placeholder -->
    <section id="updateDelete">
        <h3>Update/Delete Records</h3>
        <p>Use the Students, Teachers, and Courses sections to update or delete records.</p>
    </section>
</div>
</body>
</html>
