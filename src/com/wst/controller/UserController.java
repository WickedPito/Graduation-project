package com.wst.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.wst.dao.UserDao;
import com.wst.entity.Admin;
import com.wst.entity.User;
import com.wst.service.UserService;
import com.wst.service.UserServiceImpl;

/**
 * 
 */

@Controller
@RequestMapping("/user")
public class UserController {
    
	@Autowired
	UserService userService;
	
    @RequestMapping("/update")
    public String update(Model model,HttpSession session, User user) throws Exception {
    	userService.updateUser(user);
        session.setAttribute("user", user);
        return "/update.jsp";
    }
    @RequestMapping("/preupdate")
    public String preupdate(HttpSession session, User user) throws Exception {
    	
        session.setAttribute("user", user);
        return "/admin/update.jsp";
    }
    @RequestMapping("/updates")
    public String updates(HttpSession session, User user) throws Exception {
    	userService.updateUser(user);
        
        return "/admin/index.jsp";
    }
    
    @RequestMapping("/list")
    public String list(HttpSession session) throws Exception {
        List list=userService.getAll();
        session.setAttribute("list", list);
        return "/admin/userlist.jsp";
    }
    
    @RequestMapping("/login")
	public String login(Model model,String id,String password,String role,HttpSession session,HttpServletResponse resp){
		List list = userService.selectById(id);
		
		if(list==null) return null;
		User user = (User) list.get(0);
		if(null!=user.getPassword()){
			
			if(user.getPassword().equals(password)){
						session.setAttribute("role", role);
			        	session.setAttribute("user", user);
						PrintWriter out;
						try {
							out = resp.getWriter();
							out.write("right");
						} catch (IOException e) {
							e.printStackTrace();
						}
				
			}
		}
		return null;
	}
    @RequestMapping("/adminlogin")
	public String adminlogin(Model model,String username,String password,HttpSession session,HttpServletResponse resp){
		Admin admin = userService.selectAdmin(username);
		
		if(admin==null) return null;
		if(null!=admin.getPassword()){
			
			if(admin.getPassword().equals(password)){
				
			        	session.setAttribute("admin", admin );
						/*PrintWriter out;
						try {
							out = resp.getWriter();
							out.write("right");
						} catch (IOException e) {
							e.printStackTrace();
						}*/
				
			}
		}
		return "/index/aindex";
	}
    @RequestMapping("/logout")
    public String logout(Model model,HttpSession session) throws Exception {
        
    	session.invalidate();
    	//session.setAttribute("user", null);
        return "/index.jsp";
    }
    @RequestMapping("/register")
	public String register(Model model,User user){
    	userService.addUser(user);
		
		return "redirect:/index.jsp";
		
	}
    
   
    
    
}
