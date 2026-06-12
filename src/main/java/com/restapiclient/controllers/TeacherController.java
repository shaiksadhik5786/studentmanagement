package com.restapiclient.controllers;

import org.springframework.beans.factory.annotation.Autowired;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.temporal.ChronoUnit;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import com.restapiclient.dto.Course;
import com.restapiclient.dto.Assignment;
import com.restapiclient.dto.GradeDetails;
import com.restapiclient.dto.StudentCourseDetails;
import com.restapiclient.dto.Teacher;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
public class TeacherController {

    @Autowired
    private PasswordEncoder passwordEncoder;

    @GetMapping("/teacherlogin")
    public String getLogin() {
        return "teacherlogin";
    }

    @PostMapping("/validateTeacher")
    public String loginTeacher(@RequestParam("email") String email,
                               @RequestParam("password") String password,
                               HttpSession session,
                               Model model) {
        RestTemplate temp = new RestTemplate();
        Teacher teacher = temp.getForObject("https://student-management-api-production-0d21.up.railway.app/teachers/byemail/" + email.trim(), Teacher.class);

        if (teacher != null && passwordEncoder.matches(password, teacher.getPassword())) {
            session.setAttribute("teacher", teacher);
            return "redirect:/teacherDashboard";
        }

        model.addAttribute("error", "Invalid email or password");
        return "teacherlogin";
    }


    @GetMapping("/teacherDashboard")
    public String teacherDashboard(Model model, HttpSession session, HttpServletResponse response) {
        RestTemplate rest = new RestTemplate();
        Teacher teacher = (Teacher) session.getAttribute("teacher");

        if (teacher == null) {
            return "teacherlogin";
        }

        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        // Courses
        Course[] courses = rest.getForObject("https://student-management-api-production-0d21.up.railway.app/students/courses//byteacher/"+teacher.getId(), Course[].class);
        model.addAttribute("courses", courses);

        // Student-course details
        StudentCourseDetails[] scd = rest.getForObject("https://student-management-api-production-0d21.up.railway.app/student/course/details/byteacher/"+teacher.getId(), StudentCourseDetails[].class);
        model.addAttribute("studentCourseDetails", scd);

        // Assignments
        Assignment[] assignments = rest.getForObject("https://student-management-api-production-0d21.up.railway.app/assignment/details/byteacher/"+teacher.getId(), Assignment[].class);
        model.addAttribute("assignments", assignments);

        return "teacherDashboard";
    }

    @PostMapping("/sendAssignmentToCourse")
    public String sendAssignmentToCourse(@RequestParam("courseId") int courseId,
                                         @ModelAttribute Assignment assignment) throws ParseException {
        RestTemplate rest = new RestTemplate();
        
        Date d1 = new Date(); // today

        // Parse string into Date
     // Parse string into Date (ISO format yyyy-MM-dd)
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date d2 = sdf.parse(assignment.getDueDate());


        LocalDate start = d1.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        LocalDate end   = d2.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();

        long daysBetween = ChronoUnit.DAYS.between(start, end);
        
        int days = (int)daysBetween;
        assignment.setDaysRemaining(days);
        rest.postForObject("https://student-management-api-production-0d21.up.railway.app/assignments/sendToCourse/" + courseId,
                           assignment, Assignment.class);
        return "redirect:/teacherDashboard";
    }

    @PostMapping("/addgrade")
    public String addGrade(@RequestParam("studentCourseDetailsId") int scdId,
                           @RequestParam("gradeOne") Integer gradeOne,
                           @RequestParam("gradeTwo") Integer gradeTwo,
                           @RequestParam("gradeThree") Integer gradeThree) {
        RestTemplate rest = new RestTemplate();

        GradeDetails grade = new GradeDetails();
        grade.setGradeOne(gradeOne);
        grade.setGradeTwo(gradeTwo);
        grade.setGradeThree(gradeThree);

        GradeDetails savedgrade = rest.postForObject("https://student-management-api-production-0d21.up.railway.app/grade/details/", grade, GradeDetails.class);

        StudentCourseDetails scd = new StudentCourseDetails();
        scd.setId(scdId);
        scd.setGradeDetails(savedgrade);
        rest.put("https://student-management-api-production-0d21.up.railway.app/student/course/details/", scd);

        return "redirect:/teacherDashboard";
    }

    @GetMapping("/teacherlogout")
    public String teacherLogout(HttpSession session) {
        session.invalidate();
        return "teacherlogin";
    }
}
