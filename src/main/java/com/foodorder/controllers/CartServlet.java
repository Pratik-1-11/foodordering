package com.foodorder.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.foodorder.model.MenuItem;
import com.foodorder.model.Order;
import com.foodorder.model.OrderItem;
import com.foodorder.dao.MenuItemDAO;
import com.foodorder.dao.OrderDAO;
import com.foodorder.dao.RestaurantDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuItemDAO = new MenuItemDAO();
    private OrderDAO orderDAO = new OrderDAO();
    private RestaurantDAO restaurantDAO = new RestaurantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/Pages/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        
        if ("add".equals(action)) {
            addToCart(req, resp);
        } else if ("update".equals(action)) {
            updateCart(req, resp);
        } else if ("remove".equals(action)) {
            removeFromCart(req, resp);
        } else if ("clear".equals(action)) {
            clearCart(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/menu");
        }
    }
    
    private void addToCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int itemId = Integer.parseInt(req.getParameter("itemId"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            
            MenuItem item = menuItemDAO.getById(itemId);
            if (item != null) {
                HttpSession session = req.getSession();
                @SuppressWarnings("unchecked")
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                
                if (cart == null) {
                    cart = new ArrayList<>();
                }
                
                boolean found = false;
                for (CartItem ci : cart) {
                    if (ci.getMenuItemId() == itemId) {
                        ci.setQuantity(ci.getQuantity() + quantity);
                        found = true;
                        break;
                    }
                }
                
                if (!found) {
                    CartItem ci = new CartItem();
                    ci.setMenuItemId(itemId);
                    ci.setMenuItemName(item.getName());
                    ci.setPrice(item.getPrice());
                    ci.setQuantity(quantity);
                    ci.setRestaurantId(item.getRestaurantId());
                    cart.add(ci);
                }
                
                session.setAttribute("cart", cart);
            }
            
            resp.sendRedirect(req.getContextPath() + "/menu?" + req.getQueryString());
        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/menu");
        }
    }
    
    private void updateCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int itemId = Integer.parseInt(req.getParameter("itemId"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));
            
            HttpSession session = req.getSession();
            @SuppressWarnings("unchecked")
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            
            if (cart != null) {
                for (CartItem ci : cart) {
                    if (ci.getMenuItemId() == itemId) {
                        if (quantity <= 0) {
                            cart.remove(ci);
                        } else {
                            ci.setQuantity(quantity);
                        }
                        break;
                    }
                }
                session.setAttribute("cart", cart);
            }
            
            resp.sendRedirect(req.getContextPath() + "/cart");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/cart");
        }
    }
    
    private void removeFromCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int itemId = Integer.parseInt(req.getParameter("itemId"));
            
            HttpSession session = req.getSession();
            @SuppressWarnings("unchecked")
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            
            if (cart != null) {
                cart.removeIf(ci -> ci.getMenuItemId() == itemId);
                session.setAttribute("cart", cart);
            }
            
            resp.sendRedirect(req.getContextPath() + "/cart");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/cart");
        }
    }
    
    private void clearCart(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        session.removeAttribute("cart");
        resp.sendRedirect(req.getContextPath() + "/menu");
    }
    
    public static class CartItem {
        private int menuItemId;
        private String menuItemName;
        private BigDecimal price;
        private int quantity;
        private int restaurantId;
        
        public int getMenuItemId() { return menuItemId; }
        public String getMenuItemName() { return menuItemName; }
        public BigDecimal getPrice() { return price; }
        public int getQuantity() { return quantity; }
        public int getRestaurantId() { return restaurantId; }
        
        public void setMenuItemId(int menuItemId) { this.menuItemId = menuItemId; }
        public void setMenuItemName(String menuItemName) { this.menuItemName = menuItemName; }
        public void setPrice(BigDecimal price) { this.price = price; }
        public void setQuantity(int quantity) { this.quantity = quantity; }
        public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
        
        public BigDecimal getSubtotal() {
            return price.multiply(BigDecimal.valueOf(quantity));
        }
    }
}