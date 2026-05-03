<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    com.foodorder.model.User user = (com.foodorder.model.User) session.getAttribute("loggedUser");
    if(user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    
    java.util.List<com.foodorder.model.Order> orders = (java.util.List<com.foodorder.model.Order>) request.getAttribute("orders");
    int pendingCount = 0;
    int completedCount = 0;
    double totalSpent = 0;
    
    if(orders != null) {
        for(com.foodorder.model.Order o : orders) {
            if("pending".equals(o.getStatus()) || "confirmed".equals(o.getStatus()) || "preparing".equals(o.getStatus())) {
                pendingCount++;
            } else if("delivered".equals(o.getStatus())) {
                completedCount++;
            }
            totalSpent = totalSpent + o.getTotalAmount().doubleValue();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Food Ordering System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#ff6b35',
                        primaryDark: '#e55a2b',
                        secondary: '#1a1a2e'
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-50">
    <jsp:include page="/WEB-INF/components/header.jsp" />
    
    <div class="max-w-6xl mx-auto px-4 py-8">
        <!-- Welcome -->
        <div class="mb-8">
            <h1 class="text-2xl font-bold text-secondary">Welcome back, <%= user.getFullName() %>!</h1>
            <p class="text-gray-500">Here's your order activity</p>
        </div>
        
        <!-- Stats -->
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-8">
            <div class="bg-white rounded-xl shadow-sm p-6">
                <div class="flex items-center justify-between">
                    <div>
                        <p class="text-gray-500 text-sm">Active Orders</p>
                        <p class="text-2xl font-bold text-secondary"><%= pendingCount %></p>
                    </div>
                    <div class="w-12 h-12 bg-yellow-500/10 rounded-lg flex items-center justify-center">
                        <span class="text-xl">⏳</span>
                    </div>
                </div>
            </div>
            <div class="bg-white rounded-xl shadow-sm p-6">
                <div class="flex items-center justify-between">
                    <div>
                        <p class="text-gray-500 text-sm">Completed</p>
                        <p class="text-2xl font-bold text-secondary"><%= completedCount %></p>
                    </div>
                    <div class="w-12 h-12 bg-green-500/10 rounded-lg flex items-center justify-center">
                        <span class="text-xl">✅</span>
                    </div>
                </div>
            </div>
            <div class="bg-white rounded-xl shadow-sm p-6">
                <div class="flex items-center justify-between">
                    <div>
                        <p class="text-gray-500 text-sm">Total Spent</p>
                        <p class="text-2xl font-bold text-primary">$<%= String.format("%.2f", totalSpent) %></p>
                    </div>
                    <div class="w-12 h-12 bg-primary/10 rounded-lg flex items-center justify-center">
                        <span class="text-xl">💰</span>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Recent Orders -->
        <div class="bg-white rounded-xl shadow-sm overflow-hidden">
            <div class="p-4 border-b flex items-center justify-between">
                <h2 class="font-semibold text-lg">Recent Orders</h2>
                <a href="${pageContext.request.contextPath}/orders" class="text-primary hover:text-primaryDark text-sm">View All</a>
            </div>
            
            <% if(orders == null || orders.isEmpty()) { %>
            <div class="p-8 text-center">
                <p class="text-gray-500">No orders yet</p>
                <a href="${pageContext.request.contextPath}/menu" class="inline-block mt-3 text-primary hover:text-primaryDark font-medium">
                    Browse Menu
                </a>
            </div>
            <% } else { %>
            <div class="divide-y">
                <% for(com.foodorder.model.Order order : orders) { %>
                <div class="p-4 flex flex-wrap items-center justify-between gap-4">
                    <div>
                        <p class="font-semibold"><%= order.getOrderNumber() %></p>
                        <p class="text-gray-500 text-sm"><%= order.getRestaurantName() %> • <%= order.getOrderDate() %></p>
                    </div>
                    <div class="flex items-center gap-3">
                        <span class="px-3 py-1 text-xs rounded-full 
                            <% if("delivered".equals(order.getStatus())) { %>bg-green-100 text-green-700<% } else if("cancelled".equals(order.getStatus())) { %>bg-red-100 text-red-700<% } else { %>bg-yellow-100 text-yellow-700<% } %>">
                            <%= order.getStatus() %>
                        </span>
                        <span class="font-medium">$<%= order.getTotalAmount() %></span>
                    </div>
                </div>
                <% } %>
            </div>
            <% } %>
        </div>
        
        <!-- Quick Actions -->
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mt-8">
            <a href="${pageContext.request.contextPath}/menu" class="bg-gradient-to-r from-primary to-orange-400 text-white rounded-xl p-6 flex items-center justify-between hover:shadow-lg transition">
                <div>
                    <h3 class="text-lg font-semibold">Order Again</h3>
                    <p class="text-white/80">Browse your favorite restaurants</p>
                </div>
                <span class="text-2xl">🍽️</span>
            </a>
            <a href="${pageContext.request.contextPath}/profile" class="bg-white rounded-xl shadow-sm p-6 flex items-center justify-between hover:shadow-md transition">
                <div>
                    <h3 class="text-lg font-semibold text-secondary">Edit Profile</h3>
                    <p class="text-gray-500 text-sm">Update your account details</p>
                </div>
                <span class="text-2xl">👤</span>
            </a>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>