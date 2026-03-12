<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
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
        String[] sports = request.getParameterValues("sport");
    	String spt = "", spt1 = "";
    	boolean chk = (sports != null);
    	if(chk){
    	for (String hobby : sports) {
    		/*
    		switch (hobby){
    		case "soccer":
    			hobby = "축구";
    			spt += "축구";
    			break;
    		case "basketball":
    			hobby = "농구";
    			spt += "농구";
    			break;
    		case "badminton":
    			hobby = "배드민턴";
    			spt += "배드민턴";
    			break;
    		}
    		*/
    		spt += hobby + " ";
    	}}
    	String msg = !chk ? "취미가 없으신가봐요." : "당신이 선택한 스포츠는 "+ spt +" 입니다.";
    	if(!chk){			%>
    		<h1>취미가 없으신가보네요.</h1>
    <%	}else{				
        	for (String hobby : sports) {
        		spt1 += hobby + " ";
        	}						%>
	<h1>당신이 선택한 스포츠는 <%= spt1 %>입니다.</h1>
    <%}		%>
    <h1><%= msg %></h1>
    <hr>
    version2
    <%
    	Map<String, String> vals = new HashMap();
    		vals.put( "soccer","축구");
    		vals.put( "basketball","농구");
    		vals.put( "badminton","배드민턴");
    		
    		for(String s : sports){	%>
    			<h1><%= vals.get(s) %></h1>
    		<% } %>
</body>

</html>