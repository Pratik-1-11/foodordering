package com.foodorder.controllers;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.foodorder.dao.RestaurantDAO;
import com.foodorder.dao.MenuItemDAO;
import com.foodorder.dao.CategoryDAO;
import com.foodorder.model.Restaurant;
import com.foodorder.model.MenuItem;
import com.foodorder.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO = new RestaurantDAO();
    private MenuItemDAO menuItemDAO = new MenuItemDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String restaurantId = req.getParameter("restaurant");
            String categoryId = req.getParameter("category");
            
            List<Restaurant> restaurants = restaurantDAO.getAllApproved();
            List<Category> categories = categoryDAO.getAll();
            
            if (restaurantId != null && !restaurantId.isEmpty()) {
                int rId = Integer.parseInt(restaurantId);
                Restaurant restaurant = restaurantDAO.getById(rId);
                req.setAttribute("selectedRestaurant", restaurant);
                
                if (categoryId != null && !categoryId.isEmpty()) {
                    int cId = Integer.parseInt(categoryId);
                    List<MenuItem> items = menuItemDAO.getByRestaurantIdAndCategory(rId, cId);
                    req.setAttribute("menuItems", items);
                } else {
                    List<MenuItem> items = menuItemDAO.getByRestaurantId(rId);
                    req.setAttribute("menuItems", items);
                }
            } else {
                List<MenuItem> items = menuItemDAO.getFeatured();
                req.setAttribute("menuItems", items);
            }
            
            req.setAttribute("restaurants", restaurants);
            req.setAttribute("categories", categories);
            
            req.getRequestDispatcher("/WEB-INF/Pages/menu.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load menu");
            req.getRequestDispatcher("/WEB-INF/Pages/menu.jsp").forward(req, resp);
        }
    }
}