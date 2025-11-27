package com.akash.JavaClasses;

import javax.persistence.Entity;
import javax.persistence.Id;
import org.springframework.stereotype.Component;

@Entity
@Component
public class Chef {
	
		@Id
		private int chid;  // Auto-increment
	    private String chname;
	    private String chspecialty;
	    private String chopenTime;
	    private String chcloseTime;
	    private String chaddress;
	    private String charea;
	    private String chcity;
	    private String chpincode;
	    private String chcontact;
	    private String chemail;
	    private String chpassword;
	    private String chstatus;  // "pending", "approved", or "disapproved"
		public int getChid() {
			return chid;
		}
		public void setChid(int chid) {
			this.chid = chid;
		}
		public String getChname() {
			return chname;
		}
		public void setChname(String chname) {
			this.chname = chname;
		}
		public String getChspecialty() {
			return chspecialty;
		}
		public void setChspecialty(String chspecialty) {
			this.chspecialty = chspecialty;
		}
		public String getChopenTime() {
			return chopenTime;
		}
		public void setChopenTime(String chopenTime) {
			this.chopenTime = chopenTime;
		}
		public String getChcloseTime() {
			return chcloseTime;
		}
		public void setChcloseTime(String chcloseTime) {
			this.chcloseTime = chcloseTime;
		}
		public String getChaddress() {
			return chaddress;
		}
		public void setChaddress(String chaddress) {
			this.chaddress = chaddress;
		}
		public String getCharea() {
			return charea;
		}
		public void setCharea(String charea) {
			this.charea = charea;
		}
		public String getChcity() {
			return chcity;
		}
		public void setChcity(String chcity) {
			this.chcity = chcity;
		}
		public String getChpincode() {
			return chpincode;
		}
		public void setChpincode(String chpincode) {
			this.chpincode = chpincode;
		}
		public String getChcontact() {
			return chcontact;
		}
		public void setChcontact(String chcontact) {
			this.chcontact = chcontact;
		}
		public String getChemail() {
			return chemail;
		}
		public void setChemail(String chemail) {
			this.chemail = chemail;
		}
		public String getChpassword() {
			return chpassword;
		}
		public void setChpassword(String chpassword) {
			this.chpassword = chpassword;
		}
		public String getChstatus() {
			return chstatus;
		}
		public void setChstatus(String chstatus) {
			this.chstatus = chstatus;
		}
		@Override
		public String toString() {
			return "Chef [chid=" + chid + ", chname=" + chname + ", chspecialty=" + chspecialty + ", chopenTime="
					+ chopenTime + ", chcloseTime=" + chcloseTime + ", chaddress=" + chaddress + ", charea=" + charea
					+ ", chcity=" + chcity + ", chpincode=" + chpincode + ", chcontact=" + chcontact + ", chemail="
					+ chemail + ", chpassword=" + chpassword + ", chstatus=" + chstatus + "]";
		}
		public Chef(int chid, String chname, String chspecialty, String chopenTime, String chcloseTime,
				String chaddress, String charea, String chcity, String chpincode, String chcontact, String chemail,
				String chpassword, String chstatus) {
			super();
			this.chid = chid;
			this.chname = chname;
			this.chspecialty = chspecialty;
			this.chopenTime = chopenTime;
			this.chcloseTime = chcloseTime;
			this.chaddress = chaddress;
			this.charea = charea;
			this.chcity = chcity;
			this.chpincode = chpincode;
			this.chcontact = chcontact;
			this.chemail = chemail;
			this.chpassword = chpassword;
			this.chstatus = chstatus;
		}
		public Chef() {
			super();
			// TODO Auto-generated constructor stub
		}

}