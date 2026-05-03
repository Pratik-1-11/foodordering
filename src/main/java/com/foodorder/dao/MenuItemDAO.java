package com.foodorder.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foodorder.config.DBConfig;
import com.foodorder.model.MenuItem;

public class MenuItemDAO {
    
    public List<MenuItem> getByRestaurantId(int restaurantId) throws SQLException {
        List<MenuItem> items = new ArrayList<>();
        String sql = "SELECT m.*, c.name as category_name, r.name as restaurant_name " +
                   "FROM menu_items m " +
                   "LEFT JOIN categories c ON m.category_id = c.id " +
                   "LEFT JOIN restaurants r ON m.restaurant_id = r.id " +
                   "WHERE m.restaurant_id = ? AND m.is_available = TRUE " +
                   "ORDER BY m.is_featured DESC, c.display_order, m.name";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, restaurantId);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapResultSetToMenuItem(rs));
                }
            }
        }
        return items;
    }
    
    public List<MenuItem> getByRestaurantIdAndCategory(int restaurantId, int categoryId) throws SQLException {
        List<MenuItem> items = new ArrayList<>();
        String sql = "SELECT m.*, c.name as category_name, r.name as restaurant_name " +
                   "FROM menu_items m " +
                   "LEFT JOIN categories c ON m.category_id = c.id " +
                   "LEFT JOIN restaurants r ON m.restaurant_id = r.id " +
                   "WHERE m.restaurant_id = ? AND m.category_id = ? AND m.is_available = TRUE " +
                   "ORDER BY m.name";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, restaurantId);
            ps.setInt(2, categoryId);
            
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    items.add(mapResultSetToMenuItem(rs));
                }
            }
        }
        return items;
    }
    
    public List<MenuItem> getFeatured() throws SQLException {
        List<MenuItem> items = new ArrayList<>();
        String sql = "SELECT m.*, c.name as category_name, r.name as restaurant_name " +
                   "FROM menu_items m " +
                   "LEFT JOIN categories c ON m.category_id = c.id " +
                   "LEFT JOIN restaurants r ON m.restaurant_id = r.id " +
                   "WHERE m.is_featured = TRUE AND m.is_available = TRUE " +
                   "ORDER BY r.name";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                items.add(mapResultSetToMenuItem(rs));
            }
        }
        return items;
    }
    
    public List<MenuItem> getAll() throws SQLException {
        List<MenuItem> items = new ArrayList<>();
        String sql = "SELECT m.*, c.name as category_name, r.name as restaurant_name " +
                   "FROM menu_items m " +
                   "LEFT JOIN categories c ON m.category_id = c.id " +
                   "LEFT JOIN restaurants r ON m.restaurant_id = r.id " +
                   "ORDER BY r.name, c.display_order, m.name";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                items.add(mapResultSetToMenuItem(rs));
            }
        }
        return items;
    }
    
    public MenuItem getById(int id) throws SQLException {
        String sql = "SELECT m.*, c.name as category_name, r.name as restaurant_name " +
                   "FROM menu_items m " +
                   "LEFT JOIN categories c ON m.category_id = c.id " +
                   "LEFT JOIN restaurants r ON m.restaurant_id = r.id " +
                   "WHERE m.id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMenuItem(rs);
                }
            }
        }
        return null;
    }
    
    public int insert(MenuItem item) throws SQLException {
        String sql = "INSERT INTO menu_items (restaurant_id, category_id, name, description, price, image_url, is_available, is_featured) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            
            ps.setInt(1, item.getRestaurantId());
            ps.setInt(2, item.getCategoryId());
            ps.setString(3, item.getName());
            ps.setString(4, item.getDescription());
            ps.setBigDecimal(5, item.getPrice());
            ps.setString(6, item.getImageUrl());
            ps.setBoolean(7, item.isAvailable());
            ps.setBoolean(8, item.isFeatured());
            
            ps.executeUpdate();
            
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }
        return 0;
    }
    
    public void update(MenuItem item) throws SQLException {
        String sql = "UPDATE menu_items SET restaurant_id = ?, category_id = ?, name = ?, description = ?, " +
                     "price = ?, image_url = ?, is_available = ?, is_featured = ? WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, item.getRestaurantId());
            ps.setInt(2, item.getCategoryId());
            ps.setString(3, item.getName());
            ps.setString(4, item.getDescription());
            ps.setBigDecimal(5, item.getPrice());
            ps.setString(6, item.getImageUrl());
            ps.setBoolean(7, item.isAvailable());
            ps.setBoolean(8, item.isFeatured());
            ps.setInt(9, item.getId());
            
            ps.executeUpdate();
        }
    }
    
    public void updateAvailability(int id, boolean available) throws SQLException {
        String sql = "UPDATE menu_items SET is_available = ? WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setBoolean(1, available);
            ps.setInt(2, id);
            
            ps.executeUpdate();
        }
    }
    
    public void delete(int id) throws SQLException {
        String sql = "DELETE FROM menu_items WHERE id = ?";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
    
    public int count() throws SQLException {
        String sql = "SELECT COUNT(*) FROM menu_items WHERE is_available = TRUE";
        
        try (Connection con = DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
    private MenuItem mapResultSetToMenuItem(ResultSet rs) throws SQLException {
        MenuItem item = new MenuItem();
        item.setId(rs.getInt("id"));
        item.setRestaurantId(rs.getInt("restaurant_id"));
        item.setCategoryId(rs.getInt("category_id"));
        item.setName(rs.getString("name"));
        item.setDescription(rs.getString("description"));
        item.setPrice(rs.getBigDecimal("price"));
        item.setImageUrl(rs.getString("image_url"));
        item.setAvailable(rs.getBoolean("is_available"));
        item.setFeatured(rs.getBoolean("is_featured"));
        item.setCreatedAt(rs.getTimestamp("created_at"));
        item.setUpdatedAt(rs.getTimestamp("updated_at"));
        
        String categoryName = rs.getString("category_name");
        String restaurantName = rs.getString("restaurant_name");
        item.setCategoryName(categoryName);
        item.setRestaurantName(restaurantName);
        
        return item;
    }
}