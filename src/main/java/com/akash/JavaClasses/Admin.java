package com.akash.JavaClasses;

import javax.persistence.Entity;
import javax.persistence.Id;
import org.springframework.stereotype.Component;


@Entity
@Component
public class Admin {
	
	@Id
	private String Aemail;
	private String Apasword;
	public String getAemail() {
		return Aemail;
	}
	public void setAemail(String aemail) {
		Aemail = aemail;
	}
	public String getApasword() {
		return Apasword;
	}
	public void setApasword(String apasword) {
		Apasword = apasword;
	}
	@Override
	public String toString() {
		return "Admin [Aemail=" + Aemail + ", Apasword=" + Apasword + "]";
	}
	public Admin(String aemail, String apasword) {
		super();
		Aemail = aemail;
		Apasword = apasword;
	}
	public Admin() {
		super();
		// TODO Auto-generated constructor stub
	}
	
}
