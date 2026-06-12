package com.restapiclient.dto;

public class Course {
	
	@Override
	public String toString() {
		return "Course [id=" + id + ", code=" + code + ", name=" + name + ", teacher=" + teacher + "]";
	}

	private Integer id;
    private String code;
    private String name;

    private Teacher teacher;

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getCode() {
		return code;
	}

	public void setCode(String code) {
		this.code = code;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public Teacher getTeacher() {
		return teacher;
	}

	public void setTeacher(Teacher teacher) {
		this.teacher = teacher;
	}
    
    
}
