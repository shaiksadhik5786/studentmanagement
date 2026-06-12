package com.restapiclient.dto;

public class GradeDetails {
	
	@Override
	public String toString() {
		return "GradeDetails [id=" + id + ", gradeOne=" + gradeOne + ", gradeTwo=" + gradeTwo + ", gradeThree="
				+ gradeThree + "]";
	}
	private Integer id;
    private Integer gradeOne;
    private Integer gradeTwo;
    private Integer gradeThree;
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
		this.id = id;
	}
	public Integer getGradeOne() {
		return gradeOne;
	}
	public void setGradeOne(Integer gradeOne) {
		this.gradeOne = gradeOne;
	}
	public Integer getGradeTwo() {
		return gradeTwo;
	}
	public void setGradeTwo(Integer gradeTwo) {
		this.gradeTwo = gradeTwo;
	}
	public Integer getGradeThree() {
		return gradeThree;
	}
	public void setGradeThree(Integer gradeThree) {
		this.gradeThree = gradeThree;
	}
    
    
}
