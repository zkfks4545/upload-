<%@ page import="com.js.test.Pay0" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
  <%
    String name, count, price;
    name = request.getParameter("name");
    count = request.getParameter("count");
    price = request.getParameter("price");

    Pay0  pay = (Pay0) request.getAttribute("pay");
  %>
<h1>[결과화면]</h1>
<%--<%=count%>명이서 <%=price%> 원 나왔네요 <hr>--%>
<%--한사람당<%=(Integer.parseInt(price)/(Integer.parseInt(count)))%>원.<hr>--%>
<%--  <%=name%>님께 카뱅 송금 하세요.--%>

  <%=pay.getCount()%>명이서 <%=pay.getPrice()%> 원 나왔네요 <hr>
  한사람당<%=pay.getResult()%>원.<hr>
  <%=pay.getName()%>님께 카뱅 송금 하세요.
</body>
</html>
