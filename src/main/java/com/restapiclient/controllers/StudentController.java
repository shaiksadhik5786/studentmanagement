package com.restapiclient.controllers;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.restapiclient.dto.AssignmentDetails;
import com.restapiclient.dto.Course;
import com.restapiclient.dto.Student;
import com.restapiclient.dto.StudentCourseDetails;
import com.restapiclient.dto.UserDto;

@Controller
public class StudentController {

    @Autowired
    private PasswordEncoder passwordEncoder;

    @GetMapping("/")
    public String login() {
        return "login";
    }
    
    @GetMapping("/login")
    public String getLogin()
    {
    		return "login";
    }
    
    @PostMapping("/loginApp")
    public String loginApp(@RequestParam("email") String email,
                           @RequestParam("password") String password,
                           HttpSession session,
                           Model model) {
        RestTemplate temp = new RestTemplate();

        Student stud = temp.getForObject(
                "https://student-management-api-production-0d21.up.railway.app/students/email/" + email,
                Student.class
        );

        if (stud != null && passwordEncoder.matches(password, stud.getPassword())) {
            // store student in session
            session.setAttribute("loggedInStudent", stud);
            return "redirect:/dashboard";
        } else {
            model.addAttribute("error", "Invalid email or password");
            return "login";
        }
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model, HttpServletResponse response) {
        Student stud = (Student) session.getAttribute("loggedInStudent");
        if (stud == null) {
            return "login";
        }
        
        // prevent caching
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        RestTemplate temp = new RestTemplate();
        StudentCourseDetails[] courseDetails = temp.getForObject(
                "https://student-management-api-production-0d21.up.railway.app/student/course/details/bystudent/" + stud.getId(),
                StudentCourseDetails[].class
        );
        model.addAttribute("courses", courseDetails);

        Course[] allCourses = temp.getForObject(
                "hhttps://student-management-api-production-0d21.up.railway.app/students/courses/",
                Course[].class
        );
        model.addAttribute("allCourses", allCourses);

        model.addAttribute("student", stud);
        return "index";
    }

    @PostMapping("/completeAssignment")
    public String completeAssignment(@RequestParam("assignmentDetailId") int assignmentDetailId) {
        RestTemplate rest = new RestTemplate();

        // Call the backend PUT endpoint to mark assignment as done
        rest.put("https://student-management-api-production-0d21.up.railway.app/assignment/details/mark-done/" + assignmentDetailId, AssignmentDetails.class);

        // Redirect back to student dashboard
        return "redirect:/dashboard";
    }
    
    @PostMapping("/registerCourse")
    public String registerCourse(@RequestParam("courseId") int courseId,HttpSession session,
    								RedirectAttributes redirectAttributes) {
        RestTemplate rest = new RestTemplate();

        Student stud = (Student) session.getAttribute("loggedInStudent");
        if (stud == null) {
            return "login";
        }
        
        // Build StudentCourseDetails object
        StudentCourseDetails scd = new StudentCourseDetails();

        Student student = new Student();
        student.setId(stud.getId());
        scd.setStudent(student);

        Course course = new Course();
        course.setId(courseId);
        scd.setCourse(course);

        try {
            // Send POST request to backend
            rest.postForObject(
                    "https://student-management-api-production-0d21.up.railway.app/student/course/details/",
                    scd,
                    StudentCourseDetails.class
            );
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to register course. Please try again.");
        }

        // Redirect back to dashboard
        return "redirect:/dashboard";
    }


    
    @PostMapping("/changePassword")
    public String changePassword(@RequestParam("currentPassword") String currentPassword,
                                 @RequestParam("newPassword") String newPassword,
                                 HttpSession session,
                                 RedirectAttributes redirectAttributes) {
        Student stud = (Student) session.getAttribute("loggedInStudent");
        if (stud == null) {
            return "redirect:/login";
        }

        if (!passwordEncoder.matches(currentPassword, stud.getPassword())) {
            redirectAttributes.addFlashAttribute("error", "Current password is incorrect");
            return "redirect:/dashboard";
        }

        stud.setPassword(passwordEncoder.encode(newPassword));
        RestTemplate rest = new RestTemplate();
        rest.put("https://student-management-api-production-0d21.up.railway.app/students/updatePassword/" + stud.getId(), stud);

        redirectAttributes.addFlashAttribute("message", "Password updated successfully");
        return "redirect:/dashboard";
    }


    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
