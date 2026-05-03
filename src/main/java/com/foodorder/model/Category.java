package com.foodorder.model;

public class Category {
    private int id;
    private String name;
    private String icon;
    private int displayOrder;

    public Category() {}

    public Category(int id, String name, String icon, int displayOrder) {
        this.id = id;
        this.name = name;
        this.icon = icon;
        this.displayOrder = displayOrder;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getIcon() { return icon; }
    public int getDisplayOrder() { return displayOrder; }

    public void setId(int id) { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setIcon(String icon) { this.icon = icon; }
    public void setDisplayOrder(int displayOrder) { this.displayOrder = displayOrder; }
}