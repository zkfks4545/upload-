<%@page import="com.js.attr.Result"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
p : <%=request.getParameter("price") %>
m : <%=request.getParameter("money") %>
rr : <%=request.getAttribute("rr") %> 


<hr>
	<%if(request.getParameter("minusex") != null){ %>
		<%=request.getParameter("minusex") %> 원 더 내세요 손님!
	<%}else{%>
		<%=request.getParameter("howmuch") %> 원 더 내세요 손님!
		<%} %>
		<hr>
		<%=request.getParameter("asd")%>원이 모자라잖아요!
		<hr>
		<%=request.getAttribute("asdasd") %>
</body>
</html>