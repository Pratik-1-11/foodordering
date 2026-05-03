package com.foodorder.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foodorder.config.DBConfig;
import com.foodorder.model.Restaurant;

public class RestaurantDAO {
    
    public List<Restaurant> getAllApproved() throws SQLException {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE status = 'approved' ORDER BY rating DESC";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                restaurants.add(mapResultSetToRestaurant(rs));
            }
        }
        return restaurants;
    }
    
    public List<Restaurant> getAll() throws SQLException {
        List<Restaurant> restaurants = new ArrayList<>();
        String sql = "SELECT * FROM restaurants ORDER BY created_at DESC";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                restaurants.add(mapResultSetToRestaurant(rs));
            }
        }
        return restaurants;
    }
    
    public Restaurant getById(int id) throws SQLException {
        String sql = "SELECT * FROM restaurants WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToRestaurant(rs);
                }
            }
        }
        return null;
    }
    
    public Restaurant getByVendorId(int vendorId) throws SQLException {
        String sql = "SELECT * FROM restaurants WHERE vendor_id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, vendorId);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToRestaurant(rs);
                }
            }
        }
        return null;
    }
    
    public int insert(Restaurant restaurant) throws SQLException {
        String sql = "INSERT INTO restaurants (vendor_id, name, description, image_url, address, phone, delivery_fee, delivery_time, status) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, restaurant.getVendorId());
            ps.setString(2, restaurant.getName());
            ps.setString(3, restaurant.getDescription());
            ps.setString(4, restaurant.getImageUrl());
            ps.setString(5, restaurant.getAddress());
            ps.setString(6, restaurant.getPhone());
            ps.setBigDecimal(7, restaurant.getDeliveryFee());
            ps.setString(8, restaurant.getDeliveryTime());
            ps.setString(9, restaurant.getStatus() != null ? restaurant.getStatus() : "pending");
            
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    public void update(Restaurant restaurant) throws SQLException {
        String sql = "UPDATE restaurants SET name = ?, description = ?, image_url = ?, address = ?, phone = ?, " +
                    "delivery_fee = ?, delivery_time = ?, status = ? WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getDescription());
            ps.setString(3, restaurant.getImageUrl());
            ps.setString(4, restaurant.getAddress());
            ps.setString(5, restaurant.getPhone());
            ps.setBigDecimal(6, restaurant.getDeliveryFee());
            ps.setString(7, restaurant.getDeliveryTime());
            ps.setString(8, restaurant.getStatus());
            ps.setInt(9, restaurant.getId());
            
            ps.executeUpdate();
        }
    }
    
    public void updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE restaurants SET status = ? WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setInt(2, id);
            
            ps.executeUpdate();
        }
    }
    
    public void updateRating(int id, double rating, int ratingCount) throws SQLException {
        String sql = "UPDATE restaurants SET rating = ?, rating_count = ? WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDouble(1, rating);
            ps.setInt(2, ratingCount);
            ps.setInt(3, id);
            
            ps.executeUpdate();
        }
    }
    
    public void delete(int id) throws SQLException {
        String sql = "DELETE FROM restaurants WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
    
    public int count() throws SQLException {
        String sql = "SELECT COUNT(*) FROM restaurants WHERE status = 'approved'";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    private Restaurant mapResultSetToRestaurant(ResultSet rs) throws SQLException {
        Restaurant r = new Restaurant();
        r.setId(rs.getInt("id"));
        r.setVendorId(rs.getInt("vendor_id"));
        r.setName(rs.getString("name"));
        r.setDescription(rs.getString("description"));
        r.setImageUrl(rs.getString("image_url"));
        r.setAddress(rs.getString("address"));
        r.setPhone(rs.getString("phone"));
        r.setRating(rs.getBigDecimal("rating"));
        r.setRatingCount(rs.getInt("rating_count"));
        r.setDeliveryFee(rs.getBigDecimal("delivery_fee"));
        r.setDeliveryTime(rs.getString("delivery_time"));
        r.setStatus(rs.getString("status"));
        r.setCreatedAt(rs.getTimestamp("created_at"));
        r.setUpdatedAt(rs.getTimestamp("updated_at"));
        return r;
    }
}