package com.wst.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.wst.dao.IndexDao;
import com.wst.entity.Chongwu;
import com.wst.entity.Info;
import com.wst.entity.Orders;
import com.wst.entity.Tiyan;

@Service
public class IndexServiceImpl implements IndexService{

	@Autowired
	IndexDao indexDao;
	
	@Override
	public List getList() {
		// TODO Auto-generated method stub
		return indexDao.getList();
	}

	@Override
	public Chongwu selectByid(Integer id) {
		// TODO Auto-generated method stub
		return indexDao.selectByid(id);
	}

	@Override
	public void addorders(Orders o) {
		// TODO Auto-generated method stub
		indexDao.addorders(o);
	}

	@Override
	public List getMyList(String username) {
		// TODO Auto-generated method stub
		return indexDao.getMyList(username);
	}

	@Override
	public List getMyListf(String username) {
		// TODO Auto-generated method stub
		return indexDao.getMyListf(username);
	}

	@Override
	public void delorder(Integer id) {
		// TODO Auto-generated method stub
		indexDao.delorder(id);
	}

	@Override
	public void deleteuser(Integer id) {
		// TODO Auto-generated method stub
		indexDao.deleteuser(id);
	}

	@Override
	public List mypet(String username) {
		// TODO Auto-generated method stub
		return indexDao.mypet(username);
	}

	@Override
	public void delpet(Integer id) {
		// TODO Auto-generated method stub
		indexDao.delpet(id);
	}

	@Override
	public void addpet(Chongwu chw) {
		// TODO Auto-generated method stub
		indexDao.addpet(chw);
	}

	@Override
	public List info() {
		// TODO Auto-generated method stub
		return indexDao.info();
	}

	@Override
	public void addinfo(Info info) {
		// TODO Auto-generated method stub
		indexDao.addinfo(info);
	}

	@Override
	public List rescue(String city) {
		// TODO Auto-generated method stub
		return indexDao.rescue(city);
	}

	@Override
	public List hospital() {
		// TODO Auto-generated method stub
		return indexDao.hospital();
	}

	@Override
	public void addtiyan(Tiyan tiyan) {
		// TODO Auto-generated method stub
		indexDao.addtiyan(tiyan);
	}

	@Override
	public void adelinfo(Integer id) {
		// TODO Auto-generated method stub
		indexDao.adelinfo(id);
	}

	@Override
	public void adeltiyan(Integer id) {
		// TODO Auto-generated method stub
		indexDao.adeltiyan(id);
	}

	@Override
	public List atiyan() {
		// TODO Auto-generated method stub
		return indexDao.atiyan();
	}

	@Override
	public Orders selectorder(Integer id) {
		// TODO Auto-generated method stub
		return indexDao.selectorder(id);
	}

	@Override
	public void updorder(Orders o) {
		// TODO Auto-generated method stub
		indexDao.updorder(o);
	}

	@Override
	public List aList() {
		// TODO Auto-generated method stub
		return indexDao.aList();
	}

}
