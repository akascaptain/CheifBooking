package com.akash.Dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.akash.JavaClasses.Booking;


@Component
public class BookingDAO {
	
	@Autowired
	private HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

	@Override
	public String toString() {
		return "BookingDAO [hibernateTemplate=" + hibernateTemplate + "]";
	}

	public BookingDAO(HibernateTemplate hibernateTemplate) {
		super();
		this.hibernateTemplate = hibernateTemplate;
	}

	public BookingDAO() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	
	
	// Save a booking
    @Transactional
    public int saveBooking(Booking booking) {
    	int i = (Integer) this.hibernateTemplate.save(booking);
        return i;
    }

    // Get bookings by chef ID
    public List<Booking> getBookingsByChefId(int chefId) {
        String query = "from Booking where chefId = ?";
        return (List<Booking>) hibernateTemplate.find(query, chefId);
    }

    // Get bookings by user ID
    public List<Booking> getBookingsByUserId(int userId) {
        String query = "from Booking where userId = ?";
        return (List<Booking>) hibernateTemplate.find(query, userId);
    }

    // Update booking status
    @Transactional
    public void updateBookingStatus(int bookingId, String status) {
        Booking booking = hibernateTemplate.get(Booking.class, bookingId);
        if (booking != null) {
            booking.setStatus(status);
            hibernateTemplate.update(booking);
        }
    }

    // Fetch all bookings
    public List<Booking> getAllBookings() {
        return hibernateTemplate.loadAll(Booking.class);
    }
    
    
}
