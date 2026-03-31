package com.wst.dao;

import java.util.List;

import com.wst.entity.Chongwu;
import com.wst.entity.Info;
import com.wst.entity.Orders;
import com.wst.entity.Tiyan;

public interface IndexDao {

	List getList();	

	List getMyList(String username);

	List search(String date);

	void deleteuser(Integer id);

	Chongwu selectByid(Integer id);

	void addorders(Orders o);

	List getMyListf(String username);

	void delorder(Integer id);

	List mypet(String username);

	void delpet(Integer id);

	void addpet(Chongwu chw);

	List info();

	void addinfo(Info info);

	List rescue(String city);

	List hospital();

	void addtiyan(Tiyan tiyan);

	void adelinfo(Integer id);

	void adeltiyan(Integer id);

	List atiyan();

	Orders selectorder(Integer id);

	void updorder(Orders o);

	List aList();



}
