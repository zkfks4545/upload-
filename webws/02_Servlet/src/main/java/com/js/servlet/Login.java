package com.js.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Login")
public class Login extends HttpServlet {
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		String pw = request.getParameter("pw");
		System.out.println(id);
		System.out.println(pw);
		
		response.setCharacterEncoding("utf-8");
		PrintWriter out = response.getWriter();
		
		out.print("<html>");
		
		out.print("<head>");
		out.print("<meta charset=\"UTF-8\">");
		
		out.print("""
				<style>
				body{text-align : center}
				h1{color : red}
				</style>
				""");
		
		out.print("</head>");
		
		out.print("<body>");
		
		out.print("<h2>ID : " + id + "</h2>");
		out.print("<h2>PW : " + pw + "</h2>");
		
		out.print("<h1>"+(id.equals("id") && (pw.equals("pw"))? "로그인 성공!" : (id.equals("id")) ? "비번 오류!" : "존재하지 않는 계정")+"</h1>");
		
		out.print("</body>");
		
		out.print("</html>");
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String pw = request.getParameter("pw");
		System.out.println(id);
		System.out.println(pw);
		
		response.setCharacterEncoding("utf-8");
		PrintWriter out = response.getWriter();
		
		out.print("<html>");
		
		out.print("<head>");
		out.print("<meta charset=\"UTF-8\">");
		
		out.print("""
				<style>
				body{text-align : center}
				h1{color : red}
				</style>
				""");
		
		out.print("</head>");
		
		out.print("<body>");
		
		out.print("<h2>ID : " + id + "</h2>");
		out.print("<h2>PW : " + pw + "</h2>");
		
		out.print("<h1>"+(id.equals("id") && (pw.equals("pw"))? "로그인 성공!" : (id.equals("id")) ? "비번 오류!" : "존재하지 않는 계정")+"</h1>");
		
		out.print("</body>");
		
		out.print("</html>");
	}

}
