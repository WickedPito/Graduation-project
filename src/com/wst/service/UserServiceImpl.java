package com.wst.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.wst.dao.UserDao;
import com.wst.entity.Admin;
import com.wst.entity.User;

@Service
public class UserServiceImpl implements UserService{
	@Autowired
	UserDao userDao;

	@Override
	public void updateUser(User user) {
		
		userDao.updateUser(user);
	}

	@Override
	public List getAll() {
		
		return userDao.getAll();
	}

	@Override
	public List selectById(String id) {
		
		return userDao.selectById(id);
	}

	@Override
	public void addUser(User user) {
		userDao.addUser(user);
		
	}

	@Override
	public Admin selectAdmin(String username) {
		// TODO Auto-generated method stub
		return userDao.selectAdmin(username);
	}
	
}
