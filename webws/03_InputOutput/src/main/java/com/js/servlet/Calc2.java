package com.js.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Calc2")
public class Calc2 extends HttpServlet {
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setCharacterEncoding("utf-8");
		PrintWriter out = response.getWriter();
		
		int x = Integer.parseInt(request.getParameter("x"));
		int y = Integer.parseInt(request.getParameter("y"));
		
		System.out.println(x+"\n"+y);
		
		out.print(htmlStringSt());
		
		out.print("<div style=\"width: 500px; background-color: ivory; border: 2px solid\">");
		
		out.printf("<div>x = %d\ty = %d\n</div>", x, y);
		
		out.printf("<div>x + y = %d</div>", x + y);
		out.printf("<div>x - y = %d</div>", x - y);
		out.printf("<div>x / y = %.1f</div>", ((double) x / y));
		out.printf("<div>x * y = %d</div>", x * y);
		
		out.print(htmlStringEd());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

	
	public String htmlStringSt() {
		return """
				<!DOCTYPE html>
				<html>
				<head>
				<meta charset="UTF-8">
				<title>Insert title here</title>
				</head>
				<body>
				""";
	}
	public String htmlStringEd() {
		return """
				</body>
				</html>
				""";
	}
}
