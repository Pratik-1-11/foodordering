package com.foodorder.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foodorder.model.Order;
import com.foodorder.model.OrderItem;
import com.foodorder.model.User;
import com.foodorder.dao.OrderDAO;
import com.foodorder.controllers.CartServlet.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/menu");
            return;
        }
        
        req.getRequestDispatcher("/WEB-INF/Pages/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("loggedUser");
        
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?redirect=/checkout");
            return;
        }
        
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/menu");
            return;
        }
        
        try {
            String restaurantId = req.getParameter("restaurantId");
            String deliveryName = req.getParameter("deliveryName");
            String deliveryPhone = req.getParameter("deliveryPhone");
            String deliveryAddress = req.getParameter("deliveryAddress");
            String paymentMethod = req.getParameter("paymentMethod");
            String notes = req.getParameter("notes");
            
            BigDecimal subtotal = BigDecimal.ZERO;
            for (CartItem item : cart) {
                subtotal = subtotal.add(item.getSubtotal());
            }
            
            BigDecimal deliveryFee = new BigDecimal("2.99");
            BigDecimal tax = subtotal.multiply(new BigDecimal("0.08"));
            BigDecimal total = subtotal.add(deliveryFee).add(tax);
            
            int restaurantIdInt = cart.get(0).getRestaurantId();
            
            Order order = new Order();
            order.setCustomerId(user.getId());
            order.setRestaurantId(restaurantIdInt);
            order.setSubtotal(subtotal);
            order.setDeliveryFee(deliveryFee);
            order.setTax(tax);
            order.setTotalAmount(total);
            order.setStatus("pending");
            order.setDeliveryName(deliveryName);
            order.setDeliveryPhone(deliveryPhone);
            order.setDeliveryAddress(deliveryAddress);
            order.setPaymentMethod(paymentMethod);
            order.setNotes(notes);
            
            List<OrderItem> orderItems = new ArrayList<>();
            for (CartItem ci : cart) {
                OrderItem oi = new OrderItem();
                oi.setMenuItemId(ci.getMenuItemId());
                oi.setMenuItemName(ci.getMenuItemName());
                oi.setQuantity(ci.getQuantity());
                oi.setUnitPrice(ci.getPrice());
                oi.setSubtotal(ci.getSubtotal());
                orderItems.add(oi);
            }
            
            int orderId = orderDAO.insert(order, orderItems);
            
            session.removeAttribute("cart");
            
            req.setAttribute("success", "Order placed successfully!");
            req.setAttribute("orderNumber", "ORD-" + orderId);
            req.getRequestDispatcher("/WEB-INF/Pages/order-confirmation.jsp").forward(req, resp);
            
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to place order. Please try again.");
            req.getRequestDispatcher("/WEB-INF/Pages/checkout.jsp").forward(req, resp);
        }
    }
}