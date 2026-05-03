package com.foodorder.controllers;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.foodorder.model.User;
import com.foodorder.dao.OrderDAO;
import com.foodorder.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("loggedUser");
        
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        if (user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            return;
        }
        
        try {
            List<Order> orders = orderDAO.getByCustomerId(user.getId());
            req.setAttribute("orders", orders);
            req.getRequestDispatcher("/WEB-INF/Pages/dashboard.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load dashboard");
            req.getRequestDispatcher("/WEB-INF/Pages/dashboard.jsp").forward(req, resp);
        }
    }
}