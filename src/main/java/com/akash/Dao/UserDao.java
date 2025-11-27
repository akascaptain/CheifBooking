package com.akash.Dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.akash.JavaClasses.User;

@Component
public class UserDao {
	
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
		return "UserDao [hibernateTemplate=" + hibernateTemplate + "]";
	}

	public UserDao(HibernateTemplate hibernateTemplate) {
		super();
		this.hibernateTemplate = hibernateTemplate;
	}

	public UserDao() {
		super();
		// TODO Auto-generated constructor stub
	}

	
	@Transactional
	public int addUser(User user){
		int i = (Integer) hibernateTemplate.save(user);
		return i;
	}
	
	
	public User getUser(int Uid){
		User user = hibernateTemplate.get(User.class, Uid);
		return user;
	}
	
	public List<User>getAllUser()
	{
		List<User>users = hibernateTemplate.loadAll(User.class);
		return users;
	}
	/**************************************************************************************************/
	public User getUserByEmailAndPassword(String email, String password) {
        String query = "FROM User WHERE Uemail = ?0 AND Upassword = ?1";
        List<User> users = (List<User>) hibernateTemplate.find(query, email, password);
        return users.isEmpty() ? null : users.get(0); // Return user if exists, else null
    }
	/**************************************************************************************************/
	@Transactional
	public void deleteUser(int Uid) 
	{
		User user = hibernateTemplate.get(User.class, Uid);
		hibernateTemplate.delete(user);
	}   
	
	@Transactional
	public void updateUser(User user) {
	    hibernateTemplate.update(user);
	}
	
}
