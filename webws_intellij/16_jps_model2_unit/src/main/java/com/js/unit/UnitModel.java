package com.js.unit;

import javax.servlet.http.HttpServletRequest;

public class UnitModel {

    public void calc(HttpServletRequest request) {
        //1. 값받기
        String xx = request.getParameter("cal");
        String calc = request.getParameter("addr");
        String result ="", insert = "";//계산하는 값, 입력받은값
        String st = "", end = "";	//단위 unit
        String color = "";	//색상클래스
        double rs;

        if(xx != null){

            boolean valid = false;

            if(calc.equals("temp") && xx.matches("-?\\d+(\\.\\d+)?"))
                valid = true;   // 온도는 음수 허용
            else if(!calc.equals("temp") && xx.matches("\\d+(\\.\\d+)?"))
                valid = true;   // 다른 단위는 양수만

            if(valid){
                double x = Double.parseDouble(xx);
                insert = String.format("%.1f ", x);

                switch(calc){
                    case "length":
                        rs = x/2.54;
                        result = String.format("%.1f ", rs);
                        st = "cm";
                        end = "inch";
                        color = "length";
                        break;
                    case "space":
                        rs = x/3.306;
                        result = String.format("%.1f ", rs);
                        st = "㎡";
                        end = "평";
                        color = "space";
                        break;
                    case "temp":
                        rs = (x*1.8)+32;
                        result = String.format("%.1f ", rs);
                        st = "°C";
                        end = "°F";
                        color = "temp";
                        break;
                    case "fast":
                        rs = x/1.609;
                        result = String.format("%.1f ", rs);
                        st = "km/h";
                        end = "mi/h";
                        color = "fast";
                        break;
                }

            }

        }


    }
}

