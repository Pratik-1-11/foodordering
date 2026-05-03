package com.foodorder.controllers.admin;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

import com.foodorder.model.User;
import com.foodorder.dao.MenuItemDAO;
import com.foodorder.dao.RestaurantDAO;
import com.foodorder.dao.CategoryDAO;
import com.foodorder.model.MenuItem;
import com.foodorder.model.Restaurant;
import com.foodorder.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/menu")
public class ManageMenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuItemDAO = new MenuItemDAO();
    private RestaurantDAO restaurantDAO = new RestaurantDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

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
            List<MenuItem> items = menuItemDAO.getAll();
            List<Restaurant> restaurants = restaurantDAO.getAll();
            List<Category> categories = categoryDAO.getAll();
            
            req.setAttribute("menuItems", items);
            req.setAttribute("restaurants", restaurants);
            req.setAttribute("categories", categories);
            
            req.getRequestDispatcher("/WEB-INF/Pages/admin/menu.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to load menu");
            req.getRequestDispatcher("/WEB-INF/Pages/admin/menu.jsp").forward(req, resp);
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
            if ("add".equals(action) || "update".equals(action)) {
                int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
                int categoryId = req.getParameter("categoryId").isEmpty() ? 0 : Integer.parseInt(req.getParameter("categoryId"));
                String name = req.getParameter("name");
                String description = req.getParameter("description");
                BigDecimal price = new BigDecimal(req.getParameter("price"));
                String imageUrl = req.getParameter("imageUrl");
                boolean isFeatured = "on".equals(req.getParameter("isFeatured"));
                
                MenuItem item = new MenuItem();
                item.setRestaurantId(restaurantId);
                item.setCategoryId(categoryId > 0 ? categoryId : 0);
                item.setName(name);
                item.setDescription(description);
                item.setPrice(price);
                item.setImageUrl(imageUrl);
                item.setAvailable(true);
                item.setFeatured(isFeatured);
                
                if ("add".equals(action)) {
                    menuItemDAO.insert(item);
                    req.setAttribute("success", "Menu item added");
                } else if ("update".equals(action)) {
                    int itemId = Integer.parseInt(req.getParameter("itemId"));
                    item.setId(itemId);
                    menuItemDAO.update(item);
                    req.setAttribute("success", "Menu item updated");
                }
            } else if ("delete".equals(action)) {
                int itemId = Integer.parseInt(req.getParameter("itemId"));
                menuItemDAO.delete(itemId);
                req.setAttribute("success", "Menu item deleted");
            } else if ("toggleAvailability".equals(action)) {
                int itemId = Integer.parseInt(req.getParameter("itemId"));
                boolean available = "true".equals(req.getParameter("available"));
                menuItemDAO.updateAvailability(itemId, available);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Failed to process menu item");
        }
        
        resp.sendRedirect(req.getContextPath() + "/admin/menu");
    }
}