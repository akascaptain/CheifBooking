package com.akash.JavaClasses;

import javax.persistence.Entity;
import javax.persistence.Id;
import org.springframework.stereotype.Component;


@Entity
@Component
public class User {
	
	@Id
	private int Uid;  // Auto-increment
    private String Uname;
    private String Ucity;
    private String Ucontact;
    private String Uaddress;
    private String Upincode;
    private String Uemail;
    private String Upassword;
	public int getUid() {
		return Uid;
	}
	public void setUid(int uid) {
		Uid = uid;
	}
	public String getUname() {
		return Uname;
	}
	public void setUname(String uname) {
		Uname = uname;
	}
	public String getUcity() {
		return Ucity;
	}
	public void setUcity(String ucity) {
		Ucity = ucity;
	}
	public String getUcontact() {
		return Ucontact;
	}
	public void setUcontact(String ucontact) {
		Ucontact = ucontact;
	}
	public String getUaddress() {
		return Uaddress;
	}
	public void setUaddress(String uaddress) {
		Uaddress = uaddress;
	}
	public String getUpincode() {
		return Upincode;
	}
	public void setUpincode(String upincode) {
		Upincode = upincode;
	}
	public String getUemail() {
		return Uemail;
	}
	public void setUemail(String uemail) {
		Uemail = uemail;
	}
	public String getUpassword() {
		return Upassword;
	}
	public void setUpassword(String upassword) {
		Upassword = upassword;
	}
	@Override
	public String toString() {
		return "User [Uid=" + Uid + ", Uname=" + Uname + ", Ucity=" + Ucity + ", Ucontact=" + Ucontact + ", Uaddress="
				+ Uaddress + ", Upincode=" + Upincode + ", Uemail=" + Uemail + ", Upassword=" + Upassword + "]";
	}
	public User(int uid, String uname, String ucity, String ucontact, String uaddress, String upincode, String uemail,
			String upassword) {
		super();
		Uid = uid;
		Uname = uname;
		Ucity = ucity;
		Ucontact = ucontact;
		Uaddress = uaddress;
		Upincode = upincode;
		Uemail = uemail;
		Upassword = upassword;
	}
	public User() {
		super();
		// TODO Auto-generated constructor stub
	}
}
