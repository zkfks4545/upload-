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
<% 
	//값 받아서 쓰기 	계산X -> model
	Result r = (Result) request.getAttribute("rr");
%>
    <h1>계산 결과22</h1>
    
    <div>
        <div>상품 가격 : <%=r.getPrice()%></div>
        <div>지불한 돈 : <%=r.getMoney()%></div>
        <div>거스름돈 : <%=r.getEx()%></div>
        <div>인삿말 : <%=r.getSay()%></div>
    </div>
    <hr>
        <%=request.getParameter("price")%> <br>
        <%=request.getParameter("money")%>
        
        <hr>
        
        1. 돈이 모자를때만 버튼이 나오게 [돈이 모자란데요?] 버튼을 누르면 output3.jsp에서 모자른 금액 안내
        	상품이 10000원 내 5000원 	5000원이 모자라요~
    <%	if(r.getEx() < 0){
    		int howmuch = r.getPrice() - r.getMoney();
    		int minusex = -1*r.getEx();
    		%>
    		<%=howmuch %>원
    		<%=minusex %>원
    		<a href="output3.jsp?minusex=<%=minusex %>">
    			<button>얼마가 모자랄까요?</button>
    		</a>
    		<a href="output3.jsp?howmuch=<%=howmuch %>">
    			<button>얼마가 모자랄까요?</button>
    		</a>
    		<a href="output3.jsp?minusex=<%=r.getPrice() - r.getMoney() %>">
    			<button>얼마가 모자랄까요?</button>
    		</a>
    		<a href="output3.jsp?minusex=<%=r.getEx() * -1 %>">
    			<button>얼마가 모자랄까요?</button>
    		</a>
    		<button onclick="location.href='output3.jsp?howmuch=<%=r.getEx() * -1%>'">얼마 모자란데요오?</button>
    		
    		<form action="output3.jsp">
    			<input name="howmuch" hidden value="<%=r.getEx() * -1%>">
    			<button>얼마요오?</button>
    		</form>
    <%	}%>
    
    <hr>
    <hr>
    
    <form action="ExController">
    	<input name="howmuch" hidden value="<%=r.getEx() * -1%>">
    	<button>얼마요오?</button>
    </form>
    
    <form action="ExController">
    	<input name="asd" value="<%=r.getEx()*-1%>">
    	<button>얼마요?(데이터는 완성)</button>
    </form>
    
</body>
</html>