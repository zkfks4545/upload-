<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
    int age = Integer.parseInt(request.getParameter("age"));
    String hi = null;
    hi = (age >= 20 ? "안녕하세요" : "안녕");
%>

<h1>인사 : <%= hi %></h1>
</body>
</html>