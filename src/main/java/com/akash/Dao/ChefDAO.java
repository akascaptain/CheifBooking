package com.akash.Dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.akash.JavaClasses.Chef;
import com.akash.JavaClasses.User;


@Component
public class ChefDAO {
	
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
		return "ChefDAO [hibernateTemplate=" + hibernateTemplate + "]";
	}

	public ChefDAO(HibernateTemplate hibernateTemplate) {
		super();
		this.hibernateTemplate = hibernateTemplate;
	}

	public ChefDAO() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	@Transactional
    public int addChef(Chef chef) {
        Integer id = (Integer) hibernateTemplate.save(chef);
        return id != null ? id : -1; // Return the generated ID or -1 if saving fails
    }
	
	
	public Chef getChef(int chid){
		Chef chef = hibernateTemplate.get(Chef.class, chid);
		return chef;
	}
	
	public List<Chef>getAllChef()
	{
		List<Chef>chefs = hibernateTemplate.loadAll(Chef.class);
		return chefs;
	}
	/**************************************************************************************************/
	public Chef getChefByEmailAndPassword(String email, String password) {
	    String query = "FROM Chef WHERE chemail = ?0 AND chpassword = ?1";
	    List<Chef> chefs = (List<Chef>) hibernateTemplate.find(query, email, password);
	    return chefs.isEmpty() ? null : chefs.get(0); // Return chef if found, or null
	}
	/**************************************************************************************************/
	@Transactional
	public void deleteChef(int chid) 
	{
		Chef chef = hibernateTemplate.get(Chef.class, chid);
		hibernateTemplate.delete(chef);
	}   
	
	@Transactional
	public void updateChef(Chef chef) {
	    hibernateTemplate.update(chef);
	}

	@Transactional
	public List<Chef> getChefsBySpecialty(String chspecialty) {
	    String query = "FROM Chef WHERE chspecialty = ?0";
	    List<Chef> chefs = (List<Chef>) hibernateTemplate.find(query, chspecialty);
	    return chefs;
	}


	
}
