package com.js.test;

public class Pay0 {
    String name;
    int price;
    int count;
    int result;

    public Pay0() {
    }

    public Pay0(String name, int price, int count, int result) {
        this.name = name;
        this.price = price;
        this.count = count;
        this.result = result;
    }

    public int getResult() {
        return result;
    }

    public void setResult(int result) {
        this.result = result;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getPrice() {
        return price;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    public int getCount() {
        return count;
    }

    public void setCount(int count) {
        this.count = count;
    }
}
