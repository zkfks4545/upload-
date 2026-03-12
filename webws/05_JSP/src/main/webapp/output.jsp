<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Insert title here</title>
  </head>
  <body>
  
  	<%!
        public int  nokori(int x, int y) {
  		return (x % y);}
    %>
  
    <% //자바코드를 사용할 수 있는 공간 
    // 1. 값 받기 
    
    int x = Integer.parseInt(request.getParameter("xx")); 
    int y = Integer.parseInt(request.getParameter("yy")); 
    int hap = x + y; 
    int cha = x - y; 
    int gop = x * y; 
    double mok = (double)x / y; 
    int nokorimono = nokori(x, y);
    %>
    

    <div style="background-color: ivory; border: 1px solid">
      <h1><%= x %> + <%= y %> = <%= hap %></h1>
      <h1><%= x %> - <%= y %> = <%= cha %></h1>
      <h1><%= x %> * <%= y %> = <%= gop %></h1>
      <h1><%= x %> / <%= y %> = <%= mok %></h1>
      <h1><%= x %> % <%= y %> = <%= nokorimono %></h1>
    </div>
  </body>
</html>
