package com.wst.controller;

import java.io.File;
import java.util.Date;
import java.util.List;
import java.util.UUID;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpSession;

import org.apache.commons.io.FileUtils;
import org.apache.ibatis.jdbc.Null;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;

import com.wst.dao.IndexDao;
import com.wst.dao.UserDao;
import com.wst.entity.Chongwu;
import com.wst.entity.Info;
import com.wst.entity.Orders;
import com.wst.entity.Tiyan;
import com.wst.entity.User;
import com.wst.service.IndexService;
import com.wst.service.UserService;

@Controller
@RequestMapping("/index")
public class IndexController
{

	@Autowired
	IndexService indexService;
	@Autowired
	UserService userService;

	@RequestMapping("/chongwu")
	public String chongwu(HttpSession session) throws Exception
	{

		List list = indexService.getList();
		session.setAttribute("list", list);
		return "/chongwu.jsp";
	}

	@RequestMapping("/tobook")
	public String tobook(HttpSession session, Integer id) throws Exception
	{
		User user = (User) session.getAttribute("user");
		if (user == null)
			return "/index.jsp";
		Orders o = new Orders();
		Chongwu ch = indexService.selectByid(id);
		o.setAge(ch.getAge());
		o.setPetname(ch.getName());
		o.setPublisher(ch.getUsername());
		o.setUsername(user.getUsername());
		if (ch.getUsername().equals(user.getUsername()))
		{
			return "/index.jsp";
		}

		User us = (User) userService.selectById(ch.getUsername()).get(0);
		o.setPhone(us.getPhone());
		o.setCity(us.getCity());
		indexService.addorders(o);

		return "/index.jsp";
	}

	@RequestMapping("/addpet")
	public String addpet(@RequestParam(value = "file", required = false) CommonsMultipartFile file, Chongwu chw,
			HttpSession session) throws Exception
	{
		if (file.getSize()==0)
			chw.setImg(null);
		else {
			String originalFilename = file.getOriginalFilename();
			int pos = originalFilename.lastIndexOf(".");

			String suffix = originalFilename.substring(pos);

			ServletContext application = session.getServletContext();
			String realPath = application.getRealPath("images");

			String uuid = UUID.randomUUID().toString();
			String fullPath = realPath + File.separator + uuid + suffix;
			System.out.println("fullPath:" + fullPath);
			FileUtils.copyInputStreamToFile(file.getInputStream(), new File(fullPath));
			// session.setAttribute("realPath", realPath);
			// new
			// File(realPath+File.separator+"babfcab6-96a6-45d7-bb46-6653268f24db.jpg").delete();
			chw.setImg(uuid + suffix);
		}
		
		User user = (User) session.getAttribute("user");
		if (user == null)
			return "/index.jsp";
		chw.setUsername(user.getUsername());

		indexService.addpet(chw);
		return "/index.jsp";
	}

	@RequestMapping("/myorder")
	public String myorder(HttpSession session) throws Exception
	{
		User user = (User) session.getAttribute("user");
		if (user == null)
			return "/index.jsp";
		List list = indexService.getMyList(user.getUsername());
		session.setAttribute("list", list);
		return "/myorder.jsp";
	}

	@RequestMapping("/myorderf")
	public String myorderf(HttpSession session) throws Exception
	{
		User user = (User) session.getAttribute("user");
		if (user == null)
			return "/index.jsp";
		List list = indexService.getMyListf(user.getUsername());
		session.setAttribute("list", list);
		return "/myorder.jsp";
	}

	@RequestMapping("/mypet")
	public String mypet(HttpSession session) throws Exception
	{
		User user = (User) session.getAttribute("user");
		List list = indexService.mypet(user.getUsername());
		session.setAttribute("list", list);
		return "/mypet.jsp";
	}

	@RequestMapping("/info")
	public String info(HttpSession session) throws Exception
	{
		List list = indexService.info();
		session.setAttribute("list", list);
		return "/info.jsp";
	}

	@RequestMapping("/addinfo")
	public String addinfo(Info info, HttpSession session) throws Exception
	{

		indexService.addinfo(info);
		return "redirect:/index/info";
	}

	@RequestMapping("/rescue")
	public String rescue(HttpSession session) throws Exception
	{
		User user = (User) session.getAttribute("user");
		List list = indexService.rescue(user.getCity());
		session.setAttribute("list", list);
		return "/rescue.jsp";
	}

	@RequestMapping("/hospital")
	public String hospital(HttpSession session) throws Exception
	{
		List list = indexService.hospital();
		session.setAttribute("list", list);
		return "/hospital.jsp";
	}

	@RequestMapping("/addtiyan")
	public String addtiyan(Tiyan tiyan, HttpSession session) throws Exception
	{

		indexService.addtiyan(tiyan);
		return "redirect:/index.jsp";
	}

	@RequestMapping("/aindex")
	public String aindex(HttpSession session) throws Exception
	{

		return "/admin/index.jsp";
	}

	@RequestMapping("/ainfo")
	public String ainfo(HttpSession session) throws Exception
	{
		List list = indexService.info();
		session.setAttribute("list", list);
		return "/admin/infolist.jsp";
	}

	@RequestMapping("/adelinfo")
	public String adelinfo(Integer id, HttpSession session) throws Exception
	{

		indexService.adelinfo(id);

		return "/index/ainfo";
	}

	@RequestMapping("/atiyan")
	public String atiyan(HttpSession session) throws Exception
	{
		List list = indexService.atiyan();
		session.setAttribute("list", list);
		return "/admin/tiyanlist.jsp";
	}

	@RequestMapping("/adeltiyan")
	public String adeltiyan(Integer id, HttpSession session) throws Exception
	{

		indexService.adeltiyan(id);

		return "/index/ainfo";
	}

	@RequestMapping("/addorder")
	public String addorder(Orders o, HttpSession session) throws Exception
	{

		indexService.addorders(o);
		;
		return "/admin/index.jsp";
	}

	@RequestMapping("/preupd")
	public String preupd(Integer id, HttpSession session) throws Exception
	{

		Orders o = indexService.selectorder(id);
		session.setAttribute("order", o);
		return "/admin/updorder.jsp";
	}

	@RequestMapping("/updorder")
	public String updorder(Orders o, HttpSession session) throws Exception
	{

		indexService.updorder(o);
		;
		return "/admin/index.jsp";
	}

	@RequestMapping("/aList")
	public String aList(HttpSession session) throws Exception
	{
		List list = indexService.aList();
		session.setAttribute("list", list);
		return "/admin/orderlist.jsp";
	}

	@RequestMapping("/delorder")
	public String delorder(Integer id, HttpSession session) throws Exception
	{

		indexService.delorder(id);

		return "/index.jsp";
	}

	@RequestMapping("/adelorder")
	public String adelorder(Integer id, HttpSession session) throws Exception
	{

		indexService.delorder(id);

		return "/admin/index.jsp";
	}

	@RequestMapping("/delpet")
	public String delpet(Integer id, HttpSession session) throws Exception
	{
		if (id < 5)
			return "/index.jsp";
		indexService.delpet(id);

		return "/index.jsp";
	}

	@RequestMapping("/deleteuser")
	public String deleteuser(String id, HttpSession session) throws Exception
	{

		indexService.deleteuser(Integer.valueOf(id));

		return "/admin/index.jsp";
	}
}
