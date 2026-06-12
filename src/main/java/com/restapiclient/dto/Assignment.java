package com.restapiclient.dto;

public class Assignment {

	@Override
	public String toString() {
		return "Assignment [id=" + id + ", daysRemaining=" + daysRemaining + ", description=" + description
				+ ", dueDate=" + dueDate + ", name=" + name +"---->"+ course +"]";
	}
	private Integer id;
    private Integer daysRemaining;
    private String description;
    private String dueDate;
    private String name;
    private Course course;
    
	public Course getCourse() {
		return course;
	}
	public void setCourse(Course course) {
		this.course = course;
	}
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
		this.id = id;
	}
	public Integer getDaysRemaining() {
		return daysRemaining;
	}
	public void setDaysRemaining(Integer daysRemaining) {
		this.daysRemaining = daysRemaining;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getDueDate() {
		return dueDate;
	}
	public void setDueDate(String dueDate) {
		this.dueDate = dueDate;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
    
    
}
