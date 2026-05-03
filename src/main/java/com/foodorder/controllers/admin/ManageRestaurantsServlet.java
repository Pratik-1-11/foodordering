package com.foodorder.controllers.admin;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.foodorder.model.User;
import com.foodorder.dao.RestaurantDAO;
import com.foodorder.dao.UserDAO;
import com.foodorder.model.Restaurant;
import com.foodorder.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/restaurants")
public class ManageRestaurantsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO = new RestaurantDAO();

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
            List<Restaurant> restaurants = restaurantDAO.getAll();
            req.setAttribute("restaurants", restaurants);
            req.getRequestDispatcher("/WEB-INF/Pages/admin/restaurants.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load restaurants");
            req.getRequestDispatcher("/WEB-INF/Pages/admin/restaurants.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("loggedUser");
        
        if (user == null || !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String action = req.getParameter("action");
        
        try {
            if ("approve".equals(action)) {
                int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
                restaurantDAO.updateStatus(restaurantId, "approved");
                req.setAttribute("success", "Restaurant approved");
            } else if ("reject".equals(action)) {
                int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
                restaurantDAO.updateStatus(restaurantId, "rejected");
                req.setAttribute("success", "Restaurant rejected");
            } else if ("delete".equals(action)) {
                int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
                restaurantDAO.delete(restaurantId);
                req.setAttribute("success", "Restaurant deleted");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to process restaurant");
        }
        
        doGet(req, resp);
    }
}