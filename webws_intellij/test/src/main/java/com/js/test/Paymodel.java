package com.js.test;

import javax.servlet.http.HttpServletRequest;

public class Paymodel {
    public static void calc(HttpServletRequest request){
        String name=request.getParameter("name");
        int price=Integer.parseInt(request.getParameter("price"));
        int count=Integer.parseInt(request.getParameter("count"));

        int perPrice = price/count;

        Pay0 pay = new Pay0();

        pay.setName(name);
        pay.setPrice(price);
        pay.setCount(count);
        pay.setResult(perPrice);

        request.setAttribute("pay", pay);
    }

}
