package com.cdac;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;


@Controller
public class StudentController {

    @Autowired
    StudentDao dao;
    
    @GetMapping("/login")
    public String login() {
    	return "login";
    }
    @PostMapping("/login")
    public String login(
    		@RequestParam("username") String username,
    		@RequestParam("password") String password
    		) {
    	if("yogita".equals(username) && "a123".equals(password)) {
    		return "register";
    	}
    	return "login";
    }

    // 1. Display Registration Form

    @GetMapping("/register")
    public String register() {

        return "register";
    }


    // 2. Save Student Details

    @PostMapping("/saveStudent")
    public String saveStudent(

            @RequestParam("name") String name,

            @RequestParam("email") String email,

            @RequestParam("course") String course,

            @RequestParam("gender") String gender,

            Model model) {

        Student s = new Student();

        s.setName(name);
        s.setEmail(email);
        s.setCourse(course);
        s.setGender(gender);

        boolean result = dao.registerStudent(s);

        if (result ) {

            model.addAttribute(
                    "message",
                    "Student Registered Successfully");

        } else {

            model.addAttribute(
                    "message",
                    "Registration Failed");
        }

        return "success";
    }


    // 3. View All Students

    @GetMapping("/viewStudents")
    public String viewStudents(Model model) {

        List<Student> students = dao.getAllStudents();

        model.addAttribute("students", students);

        return "view";
    }

}
