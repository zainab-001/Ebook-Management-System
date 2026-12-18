package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.entity.User;

public class UserDAOImpl implements UserDAO {

	private Connection conn;

	public UserDAOImpl(Connection conn) {
		this.conn = conn;
	}

	// ================= REGISTER =================
	@Override
	public boolean userRegister(User us) {
		boolean f = false;

		String sql = "INSERT INTO user(name, email, phno, password) VALUES (?, ?, ?, ?)";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, us.getName());
			ps.setString(2, us.getEmail());
			ps.setString(3, us.getPhno());
			ps.setString(4, us.getPassword());

			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	// ================= LOGIN =================
	@Override
	public User login(String email, String password) {

		User us = null;
		String sql = "SELECT * FROM user WHERE email=? AND password=?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				us = new User();
				us.setId(rs.getInt("id"));
				us.setName(rs.getString("name"));
				us.setEmail(rs.getString("email"));
				us.setPhno(rs.getString("phno"));
				us.setPassword(rs.getString("password"));
				us.setAddress(rs.getString("address"));
				us.setLandmark(rs.getString("landmark"));
				us.setCity(rs.getString("city"));
				us.setState(rs.getString("state"));
				us.setPincode(rs.getString("pincode"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return us;
	}

	@Override
	public boolean checkPassword(int id,String ps) {
		
		boolean f=false;
		
		try {
			String sql="select * from user where id=? and password=?";
			PreparedStatement pst=conn.prepareStatement(sql);
			pst.setInt(1, id);
			pst.setString(2, ps);
			
			ResultSet rs=pst.executeQuery();
			while(rs.next()) {
			f=true;	
			}
			} catch (Exception e) {
				e.printStackTrace();
			}
		return f;
		
		
	}

	@Override
	public boolean updateProfile(User us) {
		boolean f = false;

		String sql = "update user set name=?, email=?, phno=? where id=?";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, us.getName());
			ps.setString(2, us.getEmail());
			ps.setString(3, us.getPhno());
			ps.setInt(4,us.getId());

			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	
	}

	@Override
	public boolean checkUser(String em) {
		boolean f=true;
		try {
		String sql = "select * from user where email=?";
		PreparedStatement ps=conn.prepareStatement(sql);
		ps.setString(1, em);
		
		ResultSet rs=ps.executeQuery();
		while(rs.next())
		{
			f=false;
		}
		
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}
	

}
