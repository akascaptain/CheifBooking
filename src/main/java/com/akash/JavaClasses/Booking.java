package com.akash.JavaClasses;

import java.time.LocalDate;
import java.time.LocalTime;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class Booking {
	
		@Id
		@GeneratedValue(strategy = GenerationType.IDENTITY)
	 	private int id;  // Auto-increment
	    private int userId;
	    private int chefId;
	    private String bookingDetails;
	    private String bookingDate;
	    private String bookingTime;
	    private String status;
		public int getId() {
			return id;
		}
		public void setId(int id) {
			this.id = id;
		}
		public int getUserId() {
			return userId;
		}
		public void setUserId(int userId) {
			this.userId = userId;
		}
		public int getChefId() {
			return chefId;
		}
		public void setChefId(int chefId) {
			this.chefId = chefId;
		}
		public String getBookingDetails() {
			return bookingDetails;
		}
		public void setBookingDetails(String bookingDetails) {
			this.bookingDetails = bookingDetails;
		}
		public String getBookingDate() {
			return bookingDate;
		}
		public void setBookingDate(String bookingDate) {
			this.bookingDate = bookingDate;
		}
		public String getBookingTime() {
			return bookingTime;
		}
		public void setBookingTime(String bookingTime) {
			this.bookingTime = bookingTime;
		}
		public String getStatus() {
			return status;
		}
		public void setStatus(String status) {
			this.status = status;
		}
		@Override
		public String toString() {
			return "Booking [id=" + id + ", userId=" + userId + ", chefId=" + chefId + ", bookingDetails="
					+ bookingDetails + ", bookingDate=" + bookingDate + ", bookingTime=" + bookingTime + ", status="
					+ status + "]";
		}
		public Booking(int id, int userId, int chefId, String bookingDetails, String bookingDate, String bookingTime,
				String status) {
			super();
			this.id = id;
			this.userId = userId;
			this.chefId = chefId;
			this.bookingDetails = bookingDetails;
			this.bookingDate = bookingDate;
			this.bookingTime = bookingTime;
			this.status = status;
		}
		public Booking() {
			super();
			// TODO Auto-generated constructor stub
		}
		
	    
}
