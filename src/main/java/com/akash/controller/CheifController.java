package com.akash.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.function.Predicate;

import javax.imageio.metadata.IIOInvalidTreeException;
import javax.net.ssl.HttpsURLConnection;
import javax.servlet.http.HttpServletRequest;

import org.apache.catalina.connector.Request;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.akash.Dao.AdminDAO;
import com.akash.Dao.BookingDAO;
import com.akash.Dao.ChefDAO;
import com.akash.Dao.UserDao;
import com.akash.JavaClasses.Admin;
import com.akash.JavaClasses.Booking;
import com.akash.JavaClasses.Chef;
import com.akash.JavaClasses.User;


@Controller
public class CheifController {
	
	private Admin admin;

	@RequestMapping("/")
	public String OpenIndexPage(){
		
		System.out.println("Opening Index page...");
		return "index";	
	}
	
	@RequestMapping("/welcomeAdmin")
	public String openAdminPage()
	{
		System.out.println("Opening Admin login page...");
		return "A01_adminLogin";
	}
	
	@RequestMapping(path="/A01_adminLogin", method = RequestMethod.POST)
	public String AdminLogin(HttpServletRequest request, Model model)
	{
		String Aemail = request.getParameter("Aemail");
		String Apasword = request.getParameter("Apasword");
		System.out.println(Aemail);
		System.out.println(Aemail);
		if(Aemail.equals("cap001@gmail.com")&& Apasword.equals("captain")){
			model.addAttribute("em",Aemail);
			return "A06_adminDashboard";
		}
		else{
			return "index";
		}
	}
	
/***########################################################################################################################*/
/*User Operations*/

	@Autowired
    private User user; 
    @Autowired
    private UserDao userDao;
	
	
	//REGISTER//////
	@RequestMapping("/newregister")
    public String openRegisterPage() {
        System.out.println("Opening Register page...");
        return "register";  // Replace with your actual JSP page for user registration
    }

	
	
    // Open the user registration page
    @RequestMapping("/ADD_User")
    public String openAddUserPage() {
        System.out.println("Opening Add User page...");
        return "U01_registerUser";  // Replace with your actual JSP page for user registration
    }

    @RequestMapping(path="/ADD_NewUser", method = RequestMethod.POST)
    public String addUser(@ModelAttribute User user, HttpServletRequest request, Model model) {
        int result = userDao.addUser(user);  // Call the DAO method to insert user data into the database
        
        if (result > 0) {
            System.out.println("User registered successfully.");
            model.addAttribute("message", "User registered successfully.");
            return "U02_userDashboard";  // Redirect to the user home page after successful registration
        } else {
            System.out.println("User registration failed.");
            model.addAttribute("message", "User registration failed. Please try again.");
            return "U01_registerUser";  // Return to the registration page in case of failure
        }
    }
    
    /**************************************************************************************************/
    @RequestMapping("/welcomeUser")
	public String openUserPage()
	{
		System.out.println("Opening User login page...");
		return "U00_userLogin";
	}
    
    @RequestMapping(path = "/loginUser", method = RequestMethod.POST)
    public String userLogin(HttpServletRequest request, Model model) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate credentials using UserDao
        User user = userDao.getUserByEmailAndPassword(email, password);

        if (user != null) {
            // Store user in session
            request.getSession().setAttribute("loggedInUser", user);

            // Add user to model for immediate use on the dashboard
            model.addAttribute("user", user);

            // Redirect to user's dashboard
            return "U02_userDashboard"; // JSP page for the user's home
        } else {
            // Invalid credentials, redirect to login page with error
            model.addAttribute("error", "Invalid email or password!");
            return "index"; // JSP page for login
        }
    }

   
    /*****************************************************************************************************/
    
    @RequestMapping("/view_User")
	public String OpenViewUser(Model model){
		
		List<User> user = userDao.getAllUser();
		model.addAttribute("userList", user);
		return "A03_viewUser";	
	}
    
   
    @RequestMapping("/uploadImage")
	public String OpenUploadImg(Model model){
		
    	System.out.println("Opening Upload Image page...");
		return "U03_imageUpload";	
	}
    
    
    @RequestMapping(path = "/deleteUser", method = RequestMethod.POST)
    public String deleteUser(HttpServletRequest request, Model model) {
        // Retrieve user ID from request
        int Uid = Integer.parseInt(request.getParameter("Uid"));

        // Delete user using UserDao
        userDao.deleteUser(Uid);

        // Add success message to the model
        model.addAttribute("message", "User deleted successfully!");

        // Redirect to the user management page or a confirmation page
        return "A07_viewAllChefs"; // JSP page for user management
    }
    
    
    
/***########################################################################################################################*/
/*Chef Operations*/
    
    @Autowired
    private Chef chef; 
    @Autowired
    private ChefDAO chefDAO;
    
    
    // Open the Chef registration page
    @RequestMapping("/ADD_Chef")
    public String openAddChefPage() {
        return "C01_registerChef";  // Render the Chef registration page
    }

    // Handle new chef registration
    @RequestMapping(path = "/ADD_NewChef", method = RequestMethod.POST)
    public String addChef(@ModelAttribute("chef") Chef chef, Model model) {
        chef.setChstatus("pending"); // Default status for new chefs
        int result = chefDAO.addChef(chef);  // Call the DAO method to insert data

        if (result > 0) {
            model.addAttribute("message", "Chef registered successfully.");
            return "C08_chefDashboard";  // Redirect to chef dashboard after registration
        } else {
            model.addAttribute("message", "Chef registration failed. Please try again.");
            return "C01_registerChef";  // Return to the registration page in case of failure
        }
    }
    
    
    /******************************************************************************************************/
    @RequestMapping("/welcomechef")
    public String openChefPage() {
        System.out.println("Opening chef login page...");
        return "C00_chefLogin"; // JSP for chef login page
    }

    @RequestMapping(path = "/loginChef", method = RequestMethod.POST)
    public String chefLogin(HttpServletRequest request, Model model) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate credentials using ChefDAO
        Chef chef = chefDAO.getChefByEmailAndPassword(email, password);

        if (chef != null) {
            // Valid chef, set chef details in model and redirect to dashboard
            model.addAttribute("chef", chef);
            return "C08_chefDashboard"; // JSP page for chef's dashboard
        } else {
            // Invalid credentials, redirect to login page with error
            model.addAttribute("error", "Invalid email or password!");
            return "C00_chefLogin"; // Redirect back to login page
        }
    }
	/*******************************************************************************************************/

    @RequestMapping("/view_chef")
	public String OpenViewChef(Model model){
		
		List<Chef> chef = chefDAO.getAllChef();
		model.addAttribute("chefList", chef);
		return "U04_viewAllCheifs";	
	}
	
    
    // Show the search form
    @GetMapping("/searchChefBySpecialtyForm")
    public String showSearchForm() {
        return "searchChefBySpecialtyForm";  // JSP page to input specialty
    }

 // Handle the form submission for searching chefs by specialty
    @PostMapping("/searchChefBySpecialty")
    public String searchChefBySpecialty(@RequestParam("chspecialty") String chspecialty, Model model) {
        List<Chef> chefs = chefDAO.getChefsBySpecialty(chspecialty);
        model.addAttribute("chefList", chefs);  // Add the result to the model
        model.addAttribute("searchQuery", chspecialty);  // To display the search input on the result page
        return "U05_viewChefsBySpecialty";  // JSP page to show search results
    }



	
/*888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888888*/
/*Booking Operations*/
    
    @Autowired
    private Booking booking;

    @Autowired
    private BookingDAO bookingDao;

    
// // Show booking form for a chef
//    @GetMapping("/bookChef")
//    public String showBookingForm(@RequestParam("chid") int chid, Model model) {
//    	
//    	
//        Chef chef = chefDAO.getChef(chid);
//        model.addAttribute("chef", chef);
//        return "U06_bookChef"; // JSP page for booking form
//    }
    
    // Show booking form for a chef
    @GetMapping("/bookChef")
    public String showBookingForm(Model model,HttpServletRequest request) {
    	
    	int chid = Integer.parseInt(request.getParameter("chid"));
    	
        Chef chef = chefDAO.getChef(chid);
        model.addAttribute("chid", chid);
        model.addAttribute("userid", user.getUid());
        model.addAttribute("chef", chef);
        return "U06_bookChef"; // JSP page for booking form
    }

    // Handle booking submission
    @RequestMapping(path="/submitBooking",method=RequestMethod.POST)
    public String submitBooking(@ModelAttribute Booking booking, HttpServletRequest request) {
    	
    	int i = bookingDao.saveBooking(booking);
    	
    	if(i>0){
    		
    		return "U04_viewAllCheifs";
    		
    	}
    	else{
    		return "bookChef";
    	}

        
    }
    
    
    

    // View user bookings
    @GetMapping("/viewUserBookings")
    public String viewUserBookings(@RequestParam("userId") int userId, Model model) {
        List<Booking> bookings = bookingDao.getBookingsByUserId(userId);
        model.addAttribute("bookings", bookings);
        return "U07_viewUserBookings";  // JSP page for user's bookings
    }

    // View chef bookings
    @GetMapping("/viewChefBookings")
    public String viewChefBookings(@RequestParam("chefId") int chefId, Model model) {
        List<Booking> bookings = bookingDao.getBookingsByChefId(chefId);
        model.addAttribute("bookings", bookings);
        return "C09_viewChefBookings";  // JSP page for chef's bookings
    }

    // Update booking status
    @PostMapping("/updateBookingStatus")
    public String updateBookingStatus(@RequestParam("bookingId") int bookingId,
                                       @RequestParam("status") String status, Model model) {
        bookingDao.updateBookingStatus(bookingId, status);
        model.addAttribute("message", "Booking status updated successfully.");
        return "redirect:/viewChefBookings";  // Redirect to chef's bookings
    }
    
    
    
 

}
