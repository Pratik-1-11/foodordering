package com.foodorder.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foodorder.config.DBConfig;
import com.foodorder.model.Order;
import com.foodorder.model.OrderItem;

public class OrderDAO {
    
    public List<Order> getByCustomerId(int customerId) throws SQLException {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, r.name as restaurant_name, u.full_name as customer_name " +
                   "FROM orders o " +
                   "LEFT JOIN restaurants r ON o.restaurant_id = r.id " +
                   "LEFT JOIN users u ON o.customer_id = u.id " +
                   "WHERE o.customer_id = ? " +
                   "ORDER BY o.order_date DESC";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, customerId);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = mapResultSetToOrder(rs);
                    order.setItems(getOrderItems(order.getId()));
                    orders.add(order);
                }
            }
        }
        return orders;
    }
    
    public List<Order> getByRestaurantId(int restaurantId) throws SQLException {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, r.name as restaurant_name, u.full_name as customer_name " +
                   "FROM orders o " +
                   "LEFT JOIN restaurants r ON o.restaurant_id = r.id " +
                   "LEFT JOIN users u ON o.customer_id = u.id " +
                   "WHERE o.restaurant_id = ? " +
                   "ORDER BY o.order_date DESC";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, restaurantId);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = mapResultSetToOrder(rs);
                    order.setItems(getOrderItems(order.getId()));
                    orders.add(order);
                }
            }
        }
        return orders;
    }
    
    public List<Order> getAll() throws SQLException {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, r.name as restaurant_name, u.full_name as customer_name " +
                   "FROM orders o " +
                   "LEFT JOIN restaurants r ON o.restaurant_id = r.id " +
                   "LEFT JOIN users u ON o.customer_id = u.id " +
                   "ORDER BY o.order_date DESC";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Order order = mapResultSetToOrder(rs);
                order.setItems(getOrderItems(order.getId()));
                orders.add(order);
            }
        }
        return orders;
    }
    
    public List<Order> getRecent(int limit) throws SQLException {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, r.name as restaurant_name, u.full_name as customer_name " +
                   "FROM orders o " +
                   "LEFT JOIN restaurants r ON o.restaurant_id = r.id " +
                   "LEFT JOIN users u ON o.customer_id = u.id " +
                   "ORDER BY o.order_date DESC LIMIT ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, limit);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    orders.add(mapResultSetToOrder(rs));
                }
            }
        }
        return orders;
    }
    
    public Order getById(int id) throws SQLException {
        String sql = "SELECT o.*, r.name as restaurant_name, u.full_name as customer_name " +
                   "FROM orders o " +
                   "LEFT JOIN restaurants r ON o.restaurant_id = r.id " +
                   "LEFT JOIN users u ON o.customer_id = u.id " +
                   "WHERE o.id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = mapResultSetToOrder(rs);
                    order.setItems(getOrderItems(order.getId()));
                    return order;
                }
            }
        }
        return null;
    }
    
    public Order getByOrderNumber(String orderNumber) throws SQLException {
        String sql = "SELECT o.*, r.name as restaurant_name, u.full_name as customer_name " +
                   "FROM orders o " +
                   "LEFT JOIN restaurants r ON o.restaurant_id = r.id " +
                   "LEFT JOIN users u ON o.customer_id = u.id " +
                   "WHERE o.order_number = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, orderNumber);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = mapResultSetToOrder(rs);
                    order.setItems(getOrderItems(order.getId()));
                    return order;
                }
            }
        }
        return null;
    }
    
    public int insert(Order order, List<OrderItem> items) throws SQLException {
        String sql = "INSERT INTO orders (order_number, customer_id, restaurant_id, subtotal, delivery_fee, tax, total_amount, " +
                   "status, delivery_name, delivery_phone, delivery_address, payment_method, payment_status, notes) " +
                   "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            
            ps.setString(1, generateOrderNumber());
            ps.setInt(2, order.getCustomerId());
            ps.setInt(3, order.getRestaurantId());
            ps.setBigDecimal(4, order.getSubtotal());
            ps.setBigDecimal(5, order.getDeliveryFee());
            ps.setBigDecimal(6, order.getTax());
            ps.setBigDecimal(7, order.getTotalAmount());
            ps.setString(8, order.getStatus() != null ? order.getStatus() : "pending");
            ps.setString(9, order.getDeliveryName());
            ps.setString(10, order.getDeliveryPhone());
            ps.setString(11, order.getDeliveryAddress());
            ps.setString(12, order.getPaymentMethod() != null ? order.getPaymentMethod() : "cash");
            ps.setString(13, "pending");
            ps.setString(14, order.getNotes());
            
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    int orderId = rs.getInt(1);
                    insertOrderItems(orderId, items);
                    return orderId;
                }
            }
        }
        return 0;
    }
    
    private void insertOrderItems(int orderId, List<OrderItem> items) throws SQLException {
        String sql = "INSERT INTO order_items (order_id, menu_item_id, menu_item_name, quantity, unit_price, subtotal) " +
                  "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            for (OrderItem item : items) {
                ps.setInt(1, orderId);
                ps.setInt(2, item.getMenuItemId());
                ps.setString(3, item.getMenuItemName());
                ps.setInt(4, item.getQuantity());
                ps.setBigDecimal(5, item.getUnitPrice());
                ps.setBigDecimal(6, item.getSubtotal());
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }
    
    public void updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setInt(2, id);
            
            ps.executeUpdate();
        }
    }
    
    public void delete(int id) throws SQLException {
        String sql = "DELETE FROM orders WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
    
    public int count() throws SQLException {
        String sql = "SELECT COUNT(*) FROM orders";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    public double getTotalRevenue() throws SQLException {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status != 'cancelled'";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getDouble(1);
            }
        }
        return 0;
    }
    
    private List<OrderItem> getOrderItems(int orderId) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setId(rs.getInt("id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setMenuItemId(rs.getInt("menu_item_id"));
                    item.setMenuItemName(rs.getString("menu_item_name"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setUnitPrice(rs.getBigDecimal("unit_price"));
                    item.setSubtotal(rs.getBigDecimal("subtotal"));
                    items.add(item);
                }
            }
        }
        return items;
    }
    
    private String generateOrderNumber() {
        return "ORD-" + System.currentTimeMillis();
    }
    
    private Order mapResultSetToOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setOrderNumber(rs.getString("order_number"));
        o.setCustomerId(rs.getInt("customer_id"));
        o.setRestaurantId(rs.getInt("restaurant_id"));
        o.setSubtotal(rs.getBigDecimal("subtotal"));
        o.setDeliveryFee(rs.getBigDecimal("delivery_fee"));
        o.setTax(rs.getBigDecimal("tax"));
        o.setTotalAmount(rs.getBigDecimal("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setDeliveryName(rs.getString("delivery_name"));
        o.setDeliveryPhone(rs.getString("delivery_phone"));
        o.setDeliveryAddress(rs.getString("delivery_address"));
        o.setPaymentMethod(rs.getString("payment_method"));
        o.setPaymentStatus(rs.getString("payment_status"));
        o.setNotes(rs.getString("notes"));
        o.setOrderDate(rs.getTimestamp("order_date"));
        o.setUpdatedAt(rs.getTimestamp("updated_at"));
        o.setRestaurantName(rs.getString("restaurant_name"));
        o.setCustomerName(rs.getString("customer_name"));
        return o;
    }
}