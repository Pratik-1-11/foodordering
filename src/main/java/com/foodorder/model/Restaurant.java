package com.foodorder.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Restaurant {
    private int id;
    private int vendorId;
    private String name;
    private String description;
    private String imageUrl;
    private String address;
    private String phone;
    private BigDecimal rating;
    private int ratingCount;
    private BigDecimal deliveryFee;
    private String deliveryTime;
    private String status;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Restaurant() {}

    public Restaurant(int id, int vendorId, String name, String description, String imageUrl,
                    String address, String phone, BigDecimal rating, int ratingCount,
                    BigDecimal deliveryFee, String deliveryTime, String status) {
        this.id = id;
        this.vendorId = vendorId;
        this.name = name;
        this.description = description;
        this.imageUrl = imageUrl;
        this.address = address;
        this.phone = phone;
        this.rating = rating;
        this.ratingCount = ratingCount;
        this.deliveryFee = deliveryFee;
        this.deliveryTime = deliveryTime;
        this.status = status;
    }

    public int getId() { return id; }
    public int getVendorId() { return vendorId; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getImageUrl() { return imageUrl; }
    public String getAddress() { return address; }
    public String getPhone() { return phone; }
    public BigDecimal getRating() { return rating; }
    public int getRatingCount() { return ratingCount; }
    public BigDecimal getDeliveryFee() { return deliveryFee; }
    public String getDeliveryTime() { return deliveryTime; }
    public String getStatus() { return status; }
    public Timestamp getCreatedAt() { return createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }

    public void setId(int id) { this.id = id; }
    public void setVendorId(int vendorId) { this.vendorId = vendorId; }
    public void setName(String name) { this.name = name; }
    public void setDescription(String description) { this.description = description; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public void setAddress(String address) { this.address = address; }
    public void setPhone(String phone) { this.phone = phone; }
    public void setRating(BigDecimal rating) { this.rating = rating; }
    public void setRatingCount(int ratingCount) { this.ratingCount = ratingCount; }
    public void setDeliveryFee(BigDecimal deliveryFee) { this.deliveryFee = deliveryFee; }
    public void setDeliveryTime(String deliveryTime) { this.deliveryTime = deliveryTime; }
    public void setStatus(String status) { this.status = status; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public boolean isApproved() {
        return "approved".equalsIgnoreCase(status);
    }
}