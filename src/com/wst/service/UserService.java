package com.wst.service;

import java.util.List;

import com.wst.entity.Admin;
import com.wst.entity.User;

public interface UserService {

	void updateUser(User user);

	List getAll();

	List selectById(String id);

	void addUser(User user);

	Admin selectAdmin(String username);

}
