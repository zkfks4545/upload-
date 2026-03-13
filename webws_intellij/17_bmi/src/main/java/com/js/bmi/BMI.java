package com.js.bmi;

public class BMI {

    private String weight;
    private String height;
    private String bmi;
    private String rank;

    public BMI(String weight, String height) {
        this.weight = weight;
        this.height = height;
    }

    public String getWeight() {
        return weight;
    }

    public String getHeight() {
        return height;
    }

    public String getBmi() {
        return bmi;
    }

    public String getRank() {
        return rank;
    }

    public void setBmi(String bmi) {
        this.bmi = bmi;
    }

    public void setRank(String rank) {
        this.rank = rank;
    }
}