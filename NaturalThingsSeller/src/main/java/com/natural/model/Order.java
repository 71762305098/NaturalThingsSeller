package com.natural.model;

import java.util.Date;

public class Order {
    private int id;
    private int userId;
    private int productId;
    private int quantity;
    private double price;
    private Date orderDate;
    private String productName;  // optional, can be used for display

    public Order() {}

    // Constructor with main fields
    public Order(int id, int userId, int productId, int quantity, double price, Date orderDate) {
        this.id = id;
        this.userId = userId;
        this.productId = productId;
        this.quantity = quantity;
        this.price = price;
        this.orderDate = orderDate;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public Date getOrderDate() { return orderDate; }
    public void setOrderDate(Date orderDate) { this.orderDate = orderDate; }

    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }
}
