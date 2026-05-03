<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - Food Ordering System</title>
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
    
    <div class="max-w-4xl mx-auto px-4 py-8">
        <h1 class="text-2xl font-bold text-secondary mb-8">My Orders</h1>
        
        <% java.util.List<com.foodorder.model.Order> orders = (java.util.List<com.foodorder.model.Order>) request.getAttribute("orders"); %>
        
        <% if(orders == null || orders.isEmpty()) { %>
        <!-- Empty State -->
        <div class="bg-white rounded-xl shadow-sm p-12 text-center">
            <svg class="w-16 h-16 text-gray-300 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
            </svg>
            <h2 class="text-lg font-semibold text-gray-600 mb-2">No Orders Yet</h2>
            <p class="text-gray-500 mb-6">You haven't placed any orders yet.</p>
            <a href="${pageContext.request.contextPath}/menu" class="inline-block bg-primary hover:bg-primaryDark text-white px-6 py-2 rounded-lg font-medium transition">
                Browse Menu
            </a>
        </div>
        <% } else { %>
        <div class="space-y-4">
            <% for(com.foodorder.model.Order order : orders) { %>
            <div class="bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="p-4 border-b flex flex-wrap items-center justify-between gap-4">
                    <div>
                        <p class="font-semibold text-lg"><%= order.getOrderNumber() %></p>
                        <p class="text-gray-500 text-sm"><%= order.getRestaurantName() %> • <%= order.getOrderDate() %></p>
                    </div>
                    <div class="flex items-center gap-3">
                        <span class="px-3 py-1 text-sm rounded-full 
                            <% if("delivered".equals(order.getStatus())) { %>bg-green-100 text-green-700<% } else if("cancelled".equals(order.getStatus())) { %>bg-red-100 text-red-700<% } else { %>bg-yellow-100 text-yellow-700<% } %>">
                            <%= order.getStatus().substring(0, 1).toUpperCase() + order.getStatus().substring(1) %>
                        </span>
                        <span class="font-bold text-lg text-primary">$<%= order.getTotalAmount() %></span>
                    </div>
                </div>
                <div class="p-4">
                    <% if(order.getItems() != null) { %>
                    <div class="space-y-2">
                        <% for(com.foodorder.model.OrderItem item : order.getItems()) { %>
                        <div class="flex justify-between text-sm">
                            <span class="text-gray-600"><%= item.getQuantity() %>x <%= item.getMenuItemName() %></span>
                            <span class="font-medium">$<%= item.getSubtotal() %></span>
                        </div>
                        <% } %>
                    </div>
                    <% } %>
                    <div class="mt-4 pt-4 border-t flex justify-between text-sm">
                        <span class="text-gray-500">Delivering to: <%= order.getDeliveryAddress() %></span>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <% } %>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>