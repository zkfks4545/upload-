<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Insert title here</title>
  </head>
  <body>
    <% //1. 값 받기 
    String id = request.getParameter("id"); 
    String pw = request.getParameter("pw"); 

    boolean idchk = id.equals("id");
    boolean pwchk = pw.equals("pw");
    
    String result = null;
    result = idchk ? pwchk ? "로그인성공" : "비번오류" : "아이디오류";
    %>

    <h1>id : <%= id %></h1>
    <h1>pw : <%= pw %></h1>
    <h1><%= result %></h1>

    <!-- 
    <%
        if(idchk){
            if(pwchk){  %>
                <h1>로그인성공</h1>
    <%       }else{ %>
                <h1>비번오류</h1>
    <%        }     
        }else{      %>
            <h1>아이디오류</h1>
    <%  }           %>
    -->
  </body>
</html>
