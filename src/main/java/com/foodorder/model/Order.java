package com.foodorder.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;

public class Order {
    private int id;
    private String orderNumber;
    private int customerId;
    private int restaurantId;
    private BigDecimal subtotal;
    private BigDecimal deliveryFee;
    private BigDecimal tax;
    private BigDecimal totalAmount;
    private String status;
    private String deliveryName;
    private String deliveryPhone;
    private String deliveryAddress;
    private String paymentMethod;
    private String paymentStatus;
    private String notes;
    private Timestamp orderDate;
    private Timestamp updatedAt;

    private String customerName;
    private String restaurantName;
    private List<OrderItem> items;

    public Order() {}

    public Order(int id, String orderNumber, int customerId, int restaurantId,
               BigDecimal subtotal, BigDecimal deliveryFee, BigDecimal tax,
               BigDecimal totalAmount, String status, String deliveryAddress,
               String paymentMethod, String notes, Timestamp orderDate) {
        this.id = id;
        this.orderNumber = orderNumber;
        this.customerId = customerId;
        this.restaurantId = restaurantId;
        this.subtotal = subtotal;
        this.deliveryFee = deliveryFee;
        this.tax = tax;
        this.totalAmount = totalAmount;
        this.status = status;
        this.deliveryAddress = deliveryAddress;
        this.paymentMethod = paymentMethod;
        this.notes = notes;
        this.orderDate = orderDate;
    }

    public int getId() { return id; }
    public String getOrderNumber() { return orderNumber; }
    public int getCustomerId() { return customerId; }
    public int getRestaurantId() { return restaurantId; }
    public BigDecimal getSubtotal() { return subtotal; }
    public BigDecimal getDeliveryFee() { return deliveryFee; }
    public BigDecimal getTax() { return tax; }
    public BigDecimal getTotalAmount() { return totalAmount; }
    public String getStatus() { return status; }
    public String getDeliveryName() { return deliveryName; }
    public String getDeliveryPhone() { return deliveryPhone; }
    public String getDeliveryAddress() { return deliveryAddress; }
    public String getPaymentMethod() { return paymentMethod; }
    public String getPaymentStatus() { return paymentStatus; }
    public String getNotes() { return notes; }
    public Timestamp getOrderDate() { return orderDate; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public String getCustomerName() { return customerName; }
    public String getRestaurantName() { return restaurantName; }
    public List<OrderItem> getItems() { return items; }

    public void setId(int id) { this.id = id; }
    public void setOrderNumber(String orderNumber) { this.orderNumber = orderNumber; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
    public void setSubtotal(BigDecimal subtotal) { this.subtotal = subtotal; }
    public void setDeliveryFee(BigDecimal deliveryFee) { this.deliveryFee = deliveryFee; }
    public void setTax(BigDecimal tax) { this.tax = tax; }
    public void setTotalAmount(BigDecimal totalAmount) { this.totalAmount = totalAmount; }
    public void setStatus(String status) { this.status = status; }
    public void setDeliveryName(String deliveryName) { this.deliveryName = deliveryName; }
    public void setDeliveryPhone(String deliveryPhone) { this.deliveryPhone = deliveryPhone; }
    public void setDeliveryAddress(String deliveryAddress) { this.deliveryAddress = deliveryAddress; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }
    public void setNotes(String notes) { this.notes = notes; }
    public void setOrderDate(Timestamp orderDate) { this.orderDate = orderDate; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    public void setRestaurantName(String restaurantName) { this.restaurantName = restaurantName; }
    public void setItems(List<OrderItem> items) { this.items = items; }

    public boolean isPending() { return "pending".equals(status); }
    public boolean isDelivered() { return "delivered".equals(status); }
    public boolean isCancelled() { return "cancelled".equals(status); }
}