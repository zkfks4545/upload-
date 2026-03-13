package com.js.bmi;

public class Calc {

    public static BMI calc(double height, double weight){

        double bmi = weight / ((height/100) * (height/100));

        String rank = bmi < 18.5 ? "저체중"
                : bmi < 23 ? "정상"
                : bmi < 25 ? "과체중"
                : bmi < 30 ? "비만"
                : "고도비만";

        BMI b = new BMI(
                String.format("%.1f", weight),
                String.format("%.1f", height)
        );

        b.setBmi(String.format("%.1f", bmi));
        b.setRank(rank);

        return b;
    }
}