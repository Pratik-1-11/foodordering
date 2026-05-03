package com.foodorder.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class MenuItem {
    private int id;
    private int restaurantId;
    private int categoryId;
    private String name;
    private String description;
    private BigDecimal price;
    private String imageUrl;
    private boolean isAvailable;
    private boolean isFeatured;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    private String restaurantName;
    private String categoryName;

    public MenuItem() {}

    public MenuItem(int id, int restaurantId, int categoryId, String name, 
                    String description, BigDecimal price, String imageUrl,
                    boolean isAvailable, boolean isFeatured) {
        this.id = id;
        this.restaurantId = restaurantId;
        this.categoryId = categoryId;
        this.name = name;
        this.description = description;
        this.price = price;
        this.imageUrl = imageUrl;
        this.isAvailable = isAvailable;
        this.isFeatured = isFeatured;
    }

    public int getId() { return id; }
    public int getRestaurantId() { return restaurantId; }
    public int getCategoryId() { return categoryId; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public BigDecimal getPrice() { return price; }
    public String getImageUrl() { return imageUrl; }
    public boolean isAvailable() { return isAvailable; }
    public boolean isFeatured() { return isFeatured; }
    public Timestamp getCreatedAt() { return createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public String getRestaurantName() { return restaurantName; }
    public String getCategoryName() { return categoryName; }

    public void setId(int id) { this.id = id; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }
    public void setName(String name) { this.name = name; }
    public void setDescription(String description) { this.description = description; }
    public void setPrice(BigDecimal price) { this.price = price; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public void setAvailable(boolean available) { isAvailable = available; }
    public void setFeatured(boolean featured) { isFeatured = featured; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
    public void setRestaurantName(String restaurantName) { this.restaurantName = restaurantName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }
}