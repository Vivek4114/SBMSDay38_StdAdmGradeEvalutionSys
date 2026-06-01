package com.nit.controller;

import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.nit.model.Student;

@Controller
public class StudentController {

	@GetMapping("/")
	public String admissionformPage() {
		return "admission-form";
	}

	@PostMapping("/info")
	public String displayInfoOnPage(@ModelAttribute("std") 
						Student student,
						Map<String, Object> map) {

		int total = student.getMarks1() + student.getMarks2() + student.getMarks3();
		double percentage = total / 3.0;

		String grade;

		if (percentage > 75)
			grade = "A";
		else if (percentage >= 60)
			grade = "B";
		else if (percentage >= 50)
			grade = "c";
		else
			grade = "fail";

		map.put("total", total);
		map.put("percentage", percentage);
		map.put("grade", grade);
		map.put("stu", student);

		return "admission-success";
	}

}
