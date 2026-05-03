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

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO = new RestaurantDAO();
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String query = req.getParameter("q");
        
        if (query == null || query.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }
        
        try {
            List<Restaurant> restaurants = restaurantDAO.getAllApproved();
            List<MenuItem> menuItems = menuItemDAO.getAll();
            
            final String searchTerm = query.toLowerCase();
            
            restaurants.removeIf(r -> !r.getName().toLowerCase().contains(searchTerm));
            menuItems.removeIf(m -> !m.getName().toLowerCase().contains(searchTerm) && 
                               (m.getDescription() == null || !m.getDescription().toLowerCase().contains(searchTerm)));
            
            req.setAttribute("query", query);
            req.setAttribute("restaurants", restaurants);
            req.setAttribute("menuItems", menuItems);
            req.setAttribute("totalResults", restaurants.size() + menuItems.size());
            
            req.getRequestDispatcher("/WEB-INF/Pages/search.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Search failed");
            req.getRequestDispatcher("/WEB-INF/Pages/search.jsp").forward(req, resp);
        }
    }
}