<%-- Header Component - Reusable navbar --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String contextPath = request.getContextPath();
    com.foodorder.model.User user = (com.foodorder.model.User) session.getAttribute("loggedUser");
%>
<nav class="bg-white shadow-sm sticky top-0 z-50" id="navbar">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
            <!-- Logo -->
            <a href="<%= contextPath %>/" class="flex items-center space-x-2">
                <div class="w-10 h-10 bg-primary rounded-lg flex items-center justify-center">
                    <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                    </svg>
                </div>
                <span class="text-xl font-bold text-secondary hidden sm:block">FoodOrder</span>
            </a>
            
            <!-- Desktop Menu -->
            <div class="hidden md:flex items-center space-x-4">
                <a href="<%= contextPath %>/" class="text-gray-600 hover:text-primary transition">Home</a>
                <a href="<%= contextPath %>/menu" class="text-gray-600 hover:text-primary transition">Menu</a>
                
                <% if(user != null) { %>
                    <button onclick="toggleCart()" class="relative p-2 text-gray-600 hover:text-primary transition">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 8a2 2 0 100-4 2 2 0 000 4z"></path>
                        </svg>
                        <span class="absolute -top-1 -right-1 bg-primary text-white text-xs w-5 h-5 rounded-full flex items-center justify-center" id="cart-count">0</span>
                    </button>
                    
                    <div class="relative group">
                        <button class="flex items-center space-x-1 text-gray-600 hover:text-primary transition">
                            <span><%= user.getFullName() %></span>
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                            </svg>
                        </button>
                        <div class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all py-2">
                            <a href="<%= contextPath %>/user/dashboard" class="block px-4 py-2 text-gray-600 hover:bg-gray-50">My Orders</a>
                            <a href="<%= contextPath %>/logout" class="block px-4 py-2 text-red-600 hover:bg-gray-50">Logout</a>
                        </div>
                    </div>
                <% } else { %>
                    <a href="<%= contextPath %>/login" class="text-gray-600 hover:text-primary transition">Login</a>
                    <a href="<%= contextPath %>/register" class="bg-primary hover:bg-primaryDark text-white px-4 py-2 rounded-lg transition">Register</a>
                <% } %>
            </div>
            
            <!-- Mobile Menu Button -->
            <button onclick="toggleMobileMenu()" class="md:hidden p-2 text-gray-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                </svg>
            </button>
        </div>
    </div>
    
    <!-- Mobile Menu -->
    <div id="mobile-menu" class="hidden md:hidden bg-white border-t">
        <div class="px-4 py-3 space-y-2">
            <a href="<%= contextPath %>/" class="block py-2 text-gray-600">Home</a>
            <a href="<%= contextPath %>/menu" class="block py-2 text-gray-600">Menu</a>
            <hr class="my-2">
            <% if(user != null) { %>
                <a href="<%= contextPath %>/user/dashboard" class="block py-2 text-gray-600">My Orders</a>
                <a href="<%= contextPath %>/logout" class="block py-2 text-red-600">Logout</a>
            <% } else { %>
                <a href="<%= contextPath %>/login" class="block py-2 text-gray-600">Login</a>
                <a href="<%= contextPath %>/register" class="block py-2 text-primary">Register</a>
            <% } %>
        </div>
    </div>
</nav>