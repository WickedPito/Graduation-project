package com.wst.dao;

import java.util.List;

import com.wst.entity.Admin;
import com.wst.entity.User;

/**
 * Created by Administrator on 17-3-16.
 */
public interface UserDao {

    List<User> getAll();

	List<User> selectById(String id);

    void deleteById(String id);

	void addUser(User user);

	void updateUser(User user);

	Admin selectAdmin(String username);

	void addAdmin(Admin admin);

	void updateAdmin(Admin admin);

}
