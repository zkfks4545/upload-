package com.js.attr;

import javax.servlet.http.HttpServletRequest;

public class Model {

	public static void getExChange(HttpServletRequest request) {
		// 1. 값
		
		int price = Integer.parseInt(request.getParameter("price"));
		int money = Integer.parseInt(request.getParameter("money"));
		
		int ex = money - price;
		
		String say = "여기 잔돈입니다!";
		if (price == money) {
			 say = "딱코 나이스!";
		}else if (price > money) {
			 say = "돈 더 가지고 오쇼";
			 ex = price - money;
		}
		
		// 결과페이지에서 뭘 쓸지?
		// price, money, ex, say
		/*
		request.setAttribute("price", price);
		request.setAttribute("money", money);
		request.setAttribute("ex", ex);
		request.setAttribute("say", say);
		*/
		
		// 위에처럼 필요한 것들을 따로 실어서 보내도 되는데,
		// 그걸 한데 뭉쳐서 보내자 (객체)
		
		Result r = new Result(price, money, ex, say);
		request.setAttribute("rr", r);
		
	}
	
	public static void makeValue(HttpServletRequest request) {
		int asd = Integer.parseInt(request.getParameter("asd"));
		asd *= -1;	//미완성 데이터의경우 양수로 만들어주기
		request.setAttribute("asdasd", asd);
	}
	
}
