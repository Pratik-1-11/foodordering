<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.foodorder.controllers.CartServlet.CartItem" %>
<%@ page import="java.math.BigDecimal" %>
<%
    java.util.List<CartItem> cart = (java.util.List<CartItem>) session.getAttribute("cart");
    BigDecimal subtotal = BigDecimal.ZERO;
    if(cart != null) {
        for(CartItem item : cart) {
            subtotal = subtotal.add(item.getSubtotal());
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cart - Food Ordering System</title>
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
        <h1 class="text-2xl font-bold text-secondary mb-8">Shopping Cart</h1>
        
        <% if(cart == null || cart.isEmpty()) { %>
        <!-- Empty Cart -->
        <div class="bg-white rounded-xl shadow-sm p-12 text-center">
            <svg class="w-20 h-20 text-gray-300 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 8a2 2 0 100-4 2 2 0 000 4z"></path>
            </svg>
            <h2 class="text-xl font-semibold text-gray-600 mb-2">Your Cart is Empty</h2>
            <p class="text-gray-500 mb-6">Add items from a restaurant to get started.</p>
            <a href="${pageContext.request.contextPath}/menu" class="inline-block bg-primary hover:bg-primaryDark text-white px-6 py-3 rounded-lg font-medium transition">
                Browse Menu
            </a>
        </div>
        <% } else { %>
        
        <div class="grid lg:grid-cols-3 gap-8">
            <!-- Cart Items -->
            <div class="lg:col-span-2 space-y-4">
                <% for(CartItem item : cart) { %>
                <div class="bg-white rounded-xl shadow-sm p-4 flex items-center gap-4">
                    <div class="w-20 h-20 bg-gray-100 rounded-lg flex items-center justify-center overflow-hidden">
                        <span class="text-2xl">🍽️</span>
                    </div>
                    <div class="flex-1">
                        <h3 class="font-semibold text-lg"><%= item.getMenuItemName() %></h3>
                        <p class="text-primary font-bold">$<%= item.getPrice() %></p>
                    </div>
                    <div class="flex items-center gap-2">
                        <form action="${pageContext.request.contextPath}/cart" method="post">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="itemId" value="<%= item.getMenuItemId() %>">
                            <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                            <button type="submit" class="w-8 h-8 border border-gray-200 rounded-lg flex items-center justify-center hover:bg-gray-50">-</button>
                        </form>
                        <span class="w-8 text-center font-medium"><%= item.getQuantity() %></span>
                        <form action="${pageContext.request.contextPath}/cart" method="post">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="itemId" value="<%= item.getMenuItemId() %>">
                            <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                            <button type="submit" class="w-8 h-8 border border-gray-200 rounded-lg flex items-center justify-center hover:bg-gray-50">+</button>
                        </form>
                    </div>
                    <div class="text-right">
                        <p class="font-semibold">$<%= item.getSubtotal() %></p>
                        <form action="${pageContext.request.contextPath}/cart" method="post">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="itemId" value="<%= item.getMenuItemId() %>">
                            <button type="submit" class="text-red-500 text-sm hover:text-red-700">Remove</button>
                        </form>
                    </div>
                </div>
                <% } %>
                
                <form action="${pageContext.request.contextPath}/cart" method="post">
                    <input type="hidden" name="action" value="clear">
                    <button type="submit" class="text-gray-500 text-sm hover:text-red-500">
                        Clear Cart
                    </button>
                </form>
            </div>
            
            <!-- Order Summary -->
            <div class="bg-white rounded-xl shadow-sm p-6 h-fit sticky top-24">
                <h2 class="font-semibold text-lg mb-4">Order Summary</h2>
                <div class="space-y-3 mb-6">
                    <div class="flex justify-between">
                        <span class="text-gray-600">Subtotal</span>
                        <span class="font-medium">$<%= subtotal %></span>
                    </div>
                    <div class="flex justify-between">
                        <span class="text-gray-600">Delivery Fee</span>
                        <span class="font-medium">$2.99</span>
                    </div>
                    <div class="flex justify-between">
                        <span class="text-gray-600">Tax (8%)</span>
                        <span class="font-medium">$<%= subtotal.multiply(new BigDecimal("0.08")).setScale(2) %></span>
                    </div>
                    <div class="flex justify-between pt-3 border-t">
                        <span class="font-semibold">Total</span>
                        <span class="font-bold text-lg text-primary">$<%= subtotal.add(new BigDecimal("2.99")).add(subtotal.multiply(new BigDecimal("0.08"))).setScale(2) %></span>
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/checkout" class="block w-full bg-primary hover:bg-primaryDark text-white text-center py-3 rounded-lg font-semibold transition">
                    Proceed to Checkout
                </a>
                <a href="${pageContext.request.contextPath}/menu" class="block text-center text-gray-500 text-sm mt-3 hover:text-primary">
                    Continue Shopping
                </a>
            </div>
        </div>
        <% } %>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>