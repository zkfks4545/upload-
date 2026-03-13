<%@ page import="com.js.bmi.BMI" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String name = (String)request.getAttribute("name");
    String pic = (String)request.getAttribute("pic");
    BMI b = (BMI)request.getAttribute("bmi");
%>

<html>
<head>
    <title>BMI 결과</title>
    <link rel="stylesheet" href="bmi.css">
</head>
<body>
<div class="container">

    <h1>BMI 결과</h1>

    <div class="items">
        <div class="item1">이름</div>
        <div class="item2"><%=name%></div>
    </div>

    <div class="items">
        <div class="item1">키</div>
        <div class="item2"><%=b.getHeight()%> cm</div>
    </div>

    <div class="items">
        <div class="item1">체중</div>
        <div class="item2"><%=b.getWeight()%> kg</div>
    </div>

    <div class="items">
        <div class="item1">BMI</div>
        <div class="item2"><%=b.getBmi()%></div>
    </div>

    <div class="items">
        <div class="item1">결과</div>
        <div class="item2"><%=b.getRank()%></div>
    </div>

    <div class="items">
        <div class="item1">사진</div>
        <div class="item2">
            <% if(pic != null){ %>
            <img src="<%=request.getContextPath()%>/img/<%=pic%>" class="upload-img">
            <% } else { %>
            <img src="<%=request.getContextPath()%>/img/sample2.jpg" class="upload-img">
            <% } %>
        </div>
    </div>

    <div class="items item3">
        <button onclick="history.back()">다시 검사</button>
    </div>

</div>
</body>
</html>