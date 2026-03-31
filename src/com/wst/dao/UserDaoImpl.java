package com.wst.dao;

import java.io.Reader;
import java.util.List;

import javax.annotation.Resource;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.wst.entity.Admin;
import com.wst.entity.User;

@Repository
public class UserDaoImpl implements UserDao {

	@Autowired
	UserDao userDao;
	
	
	private static SqlSessionFactory sqlSessionFactory;
    private static Reader reader;

    static {
        try {
            reader = Resources.getResourceAsReader("mybatis-config.xml");
            sqlSessionFactory = new SqlSessionFactoryBuilder().build(reader);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
	@Override
	public List<User> getAll() {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		List users=userDao.getAll();
		return users;
	}
	@Override
	public List<User> selectById(String id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		List users = userDao.selectById(id);
		return users;
	}
	
	@Override
	public void deleteById(String id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		userDao.deleteById(id);
		sqlSession.commit();
	}
	@Override
	public void addUser(User user) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		userDao.addUser(user);
		sqlSession.commit();
	}
	@Override
	public void updateUser(User user) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		userDao.updateUser(user);
		sqlSession.commit();
	}
	@Override
	public Admin selectAdmin(String username) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		Admin admin = userDao.selectAdmin(username);
		return admin;
	}
	@Override
	public void addAdmin(Admin admin) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		userDao.addAdmin(admin);
		sqlSession.commit();
	}
	@Override
	public void updateAdmin(Admin admin) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
		UserDao userDao = sqlSession.getMapper(UserDao.class);
		userDao.updateAdmin(admin);
		sqlSession.commit();
	}
	

}
