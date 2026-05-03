package com.foodorder.controllers.admin;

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

@WebServlet("/admin/orders")
public class ManageOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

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
            List<Order> orders = orderDAO.getAll();
            req.setAttribute("orders", orders);
            req.getRequestDispatcher("/WEB-INF/Pages/admin/orders.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load orders");
            req.getRequestDispatcher("/WEB-INF/Pages/admin/orders.jsp").forward(req, resp);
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
            if ("updateStatus".equals(action)) {
                int orderId = Integer.parseInt(req.getParameter("orderId"));
                String status = req.getParameter("status");
                orderDAO.updateStatus(orderId, status);
                req.setAttribute("success", "Order status updated");
            } else if ("delete".equals(action)) {
                int orderId = Integer.parseInt(req.getParameter("orderId"));
                orderDAO.delete(orderId);
                req.setAttribute("success", "Order deleted");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to process order");
        }
        
        doGet(req, resp);
    }
}