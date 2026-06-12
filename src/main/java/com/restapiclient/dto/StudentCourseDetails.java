package com.restapiclient.dto;

import java.util.List;

public class StudentCourseDetails {

    @Override
	public String toString() {
		return "StudentCourseDetails [id=" + id + ", course=" + course + ", student=" + student + ", gradeDetails="
				+ gradeDetails + ", assignmentDetails=" + assignmentDetails + "]";
	}

	private Integer id;

    private Course course;

    private Student student;

    private GradeDetails gradeDetails;
    
    private List<AssignmentDetails> assignmentDetails;

	public List<AssignmentDetails> getAssignmentDetails() {
		return assignmentDetails;
	}

	public void setAssignmentDetails(List<AssignmentDetails> assignmentDetails) {
		this.assignmentDetails = assignmentDetails;
	}

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public Course getCourse() {
		return course;
	}

	public void setCourse(Course course) {
		this.course = course;
	}

	public Student getStudent() {
		return student;
	}

	public void setStudent(Student student) {
		this.student = student;
	}

	public GradeDetails getGradeDetails() {
		return gradeDetails;
	}

	public void setGradeDetails(GradeDetails gradeDetails) {
		this.gradeDetails = gradeDetails;
	}
    
    
}
