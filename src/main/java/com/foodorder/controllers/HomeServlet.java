package com.foodorder.controllers;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.foodorder.dao.RestaurantDAO;
import com.foodorder.dao.MenuItemDAO;
import com.foodorder.model.Restaurant;
import com.foodorder.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO = new RestaurantDAO();
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Restaurant> restaurants = restaurantDAO.getAllApproved();
            List<MenuItem> featuredItems = menuItemDAO.getFeatured();
            
            req.setAttribute("restaurants", restaurants);
            req.setAttribute("featuredItems", featuredItems);
            
            req.getRequestDispatcher("/WEB-INF/Pages/home.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load home page");
            req.getRequestDispatcher("/WEB-INF/Pages/home.jsp").forward(req, resp);
        }
    }
}