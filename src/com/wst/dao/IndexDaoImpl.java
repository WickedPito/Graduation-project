package com.wst.dao;

import java.io.Reader;
import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.springframework.stereotype.Repository;

import com.wst.entity.Chongwu;
import com.wst.entity.Info;
import com.wst.entity.Orders;
import com.wst.entity.Tiyan;


@Repository
public class IndexDaoImpl implements IndexDao{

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
	public List getList() {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
		List list=bookDao.getList();
		return list;
	}
	
	
	@Override
	public List getMyList(String username) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
		List list=bookDao.getMyList(username);
		return list;
	}
	
	@Override
	public List search(String date) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
		List list=bookDao.search(date);
		return list;
	}
	@Override
	public void deleteuser(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.deleteuser(id);
   	    sqlSession.commit();
		
	}


	@Override
	public Chongwu selectByid(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    Chongwu list=bookDao.selectByid(id);
		return list;
	}


	@Override
	public void addorders(Orders o) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.addorders(o);
   	    sqlSession.commit();
	}


	@Override
	public List getMyListf(String username) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.getMyListf(username);
		return list;
	}


	@Override
	public void delorder(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.delorder(id);
   	    sqlSession.commit();
	}


	@Override
	public List mypet(String username) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.mypet(username);
		return list;
	}


	@Override
	public void delpet(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.delpet(id);
   	    sqlSession.commit();
	}


	@Override
	public void addpet(Chongwu chw) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.addpet(chw);
   	    sqlSession.commit();
	}


	@Override
	public List info() {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.info();
		return list;
	}


	@Override
	public void addinfo(Info info) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.addinfo(info);
   	    sqlSession.commit();
	}


	@Override
	public List rescue(String city) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.rescue(city);
		return list;
	}


	@Override
	public List hospital() {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.hospital();
		return list;
	}


	@Override
	public void addtiyan(Tiyan tiyan) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.addtiyan(tiyan);
   	    sqlSession.commit();
	}


	@Override
	public void adelinfo(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.adelinfo(id);
   	    sqlSession.commit();
	}


	@Override
	public void adeltiyan(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.adeltiyan(id);
   	    sqlSession.commit();
	}


	@Override
	public List atiyan() {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.atiyan();
		return list;
	}


	@Override
	public Orders selectorder(Integer id) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    Orders list=bookDao.selectorder(id);
		return list;
	}


	@Override
	public void updorder(Orders o) {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    bookDao.updorder(o);
   	    sqlSession.commit();
	}


	@Override
	public List aList() {
		SqlSession sqlSession = sqlSessionFactory.openSession();
   	    IndexDao bookDao = sqlSession.getMapper(IndexDao.class);
   	    List list=bookDao.aList();
		return list;
	}
	
    
}
