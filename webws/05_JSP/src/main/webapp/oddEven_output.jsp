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
		//값 받기
		
		int n = Integer.parseInt(request.getParameter("num"));%>
		<!-- <%if(n % 2 == 1) { %>
			<h1 style="color: purple;">홀</h1>
		<% }else{%>
			<h1 style="color: tomato;">짝</h1>
		<% } %> -->
		<%
		String result = null;
		String color = null;
		if (n % 2 == 1){
			result = "홀";
			color = "purple";
		} else {
			result = "짝";
			color = "tomato";
		}
        
		%>
	<!-- <%
	boolean isOdd = (n % 2 == 1);
	String result1 = isOdd ? "홀" : "짝";
	String color1  = isOdd ? "purple" : "tomato";
	%> -->

</body>
</html>