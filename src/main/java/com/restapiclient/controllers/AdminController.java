package com.restapiclient.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;

import com.restapiclient.dto.Admin;
import com.restapiclient.dto.Course;
import com.restapiclient.dto.Role;
import com.restapiclient.dto.Student;
import com.restapiclient.dto.Teacher;
import com.restapiclient.dto.UserDto;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {
	
	@Autowired
    private PasswordEncoder passwordEncoder;
	
	@GetMapping("/adminlogin")
	public String adminLogin()
	{
		return "adminlogin";
	}
	
	@GetMapping("/admin")
	public String adminHome() {
	    return "admin";
	}
	
	@PostMapping("/validateAdmin")
	public String validateAdmin(@ModelAttribute Admin admin,HttpSession session,Model model)
	{
		RestTemplate temp = new RestTemplate();
		
		Admin adm = temp.getForObject("https://student-management-api-production-0d21.up.railway.app/admin/byemail/"+admin.getEmail().trim(), Admin.class);
		
		if(adm != null && passwordEncoder.matches(admin.getPassword(), adm.getPassword()))
		{
			session.setAttribute("adminSession", adm);
			return "redirect:/adminDashboard";
		}
		
		model.addAttribute("msg", "Invalid Cradentials");
		return "adminlogin";
	}
	
	@GetMapping("/adminDashboard")
	public String getAdminDashboard(Model model, HttpSession session, HttpServletResponse response)
	{
	    Admin admin = (Admin) session.getAttribute("adminSession");

	    if (admin == null) {
	        return "redirect:/adminlogin";
	    }

	    // Prevent caching
	    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
	    response.setHeader("Pragma", "no-cache");
	    response.setDateHeader("Expires", 0);

	    RestTemplate temp = new RestTemplate();
	    Student[] students = temp.getForObject("https://student-management-api-production-0d21.up.railway.app/students/", Student[].class);
	    Teacher[] teachers = temp.getForObject("https://student-management-api-production-0d21.up.railway.app/teachers/", Teacher[].class);
	    Course[] courses = temp.getForObject("https://student-management-api-production-0d21.up.railway.app/students/courses/", Course[].class);

	    model.addAttribute("students", students);
	    model.addAttribute("teachers", teachers);
	    model.addAttribute("courses", courses);
	    model.addAttribute("totalStudents", students.length);
	    model.addAttribute("totalTeachers", teachers.length);
	    model.addAttribute("totalCourses", courses.length);

	    return "admin";
	}

	
	@GetMapping("/adminlogout")
	public String logout(HttpSession session,HttpServletResponse response)
	{
		session.invalidate();
		
		response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
	    response.setHeader("Pragma", "no-cache");
	    response.setDateHeader("Expires", 0);
		
		return "adminlogin";
	}
	@PostMapping("/addcourse")
	public String addCourse(@ModelAttribute Course course,@RequestParam("teacherId") int tid)
	{
		RestTemplate temp = new RestTemplate();
		
		Teacher teacher = new Teacher();
		teacher.setId(tid);
		course.setTeacher(teacher);
		
		Course c = temp.postForObject("https://student-management-api-production-0d21.up.railway.app/students/courses/", course, Course.class);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/addstudent")
	public String addStudent(@ModelAttribute UserDto userDto)
	{
		RestTemplate temp = new RestTemplate();
		
		userDto.setRole("Student");
		
		System.out.println(userDto.getFirstName()+ " " +userDto.getLastName());
		
		Student s = temp.postForObject("https://student-management-api-production-0d21.up.railway.app/students/", userDto, Student.class);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/addteacher")
	public String addTeacher(@ModelAttribute UserDto userDto)
	{
		RestTemplate temp = new RestTemplate();
		
		System.out.println(userDto.getFirstName()+" "+userDto.getLastName());
		
		userDto.setRole("Teacher");
		
		Teacher s = temp.postForObject("https://student-management-api-production-0d21.up.railway.app/teachers/", userDto, Teacher.class);
		
		return "redirect:/adminDashboard";
	}
	
	
	@PostMapping("/updatestudent")
	public String updateStudent(@ModelAttribute UserDto user)
	{
		RestTemplate temp = new RestTemplate();
		
		System.out.println(user.getFirstName()+ " " + user.getLastName());
		
		temp.put("https://student-management-api-production-0d21.up.railway.app/students/", user);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/updateteacher")
	public String updateTeacher(@ModelAttribute UserDto user)
	{
		RestTemplate temp = new RestTemplate();
		
		System.out.println(user.getFirstName()+" "+user.getLastName());
		
		temp.put("https://student-management-api-production-0d21.up.railway.app/teachers/", user);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/updatecourse")
	public String updateCourse(@ModelAttribute Course course,@RequestParam("teacherId") int teacherId)
	{
		RestTemplate temp = new RestTemplate();
		
		Teacher teacher = new Teacher();
		teacher.setId(teacherId);
		
		course.setTeacher(teacher);
		
		temp.put("https://student-management-api-production-0d21.up.railway.app/students/courses/", course);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/deletestudent")
	public String deleteStudent(@RequestParam("id") int id)
	{
		RestTemplate temp = new RestTemplate();
		
		temp.delete("https://student-management-api-production-0d21.up.railway.app/students/"+id);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/deleteteacher")
	public String deleteTeacher(@RequestParam("id") int id)
	{
		RestTemplate temp = new RestTemplate();
		
		temp.delete("https://student-management-api-production-0d21.up.railway.app/teacher/"+id);
		
		return "redirect:/adminDashboard";
	}
	
	@PostMapping("/deletecourse")
	public String deleteCourse(@RequestParam("id") int id)
	{
		RestTemplate temp = new RestTemplate();
		
		temp.delete("https://student-management-api-production-0d21.up.railway.app/students/courses/"+id);
		
		return "redirect:/adminDashboard";
	}
	
	
}
