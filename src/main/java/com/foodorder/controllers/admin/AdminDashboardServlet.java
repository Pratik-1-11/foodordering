package com.foodorder.controllers.admin;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.foodorder.model.User;
import com.foodorder.dao.OrderDAO;
import com.foodorder.dao.RestaurantDAO;
import com.foodorder.dao.MenuItemDAO;
import com.foodorder.model.Order;
import com.foodorder.model.Restaurant;
import com.foodorder.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();
    private RestaurantDAO restaurantDAO = new RestaurantDAO();
    private MenuItemDAO menuItemDAO = new MenuItemDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("loggedUser");
        
        if (user == null || !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        try {
            int totalOrders = orderDAO.count();
            double revenue = orderDAO.getTotalRevenue();
            List<Order> recentOrders = orderDAO.getRecent(10);
            List<Restaurant> restaurants = restaurantDAO.getAll();
            
            req.setAttribute("totalOrders", totalOrders);
            req.setAttribute("revenue", revenue);
            req.setAttribute("recentOrders", recentOrders);
            req.setAttribute("restaurants", restaurants);
            req.setAttribute("totalRestaurants", restaurants.size());
            
            req.getRequestDispatcher("/WEB-INF/Pages/admin/dashboard.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load dashboard");
            req.getRequestDispatcher("/WEB-INF/Pages/admin/dashboard.jsp").forward(req, resp);
        }
    }
}