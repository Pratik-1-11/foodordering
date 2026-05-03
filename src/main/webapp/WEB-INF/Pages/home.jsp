<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/components/header.jsp" %>

<div class="bg-gray-50">
    <!-- Hero Section -->
    <section class="relative bg-gradient-to-br from-secondary via-gray-900 to-gray-800 text-white py-20 lg:py-32">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="grid lg:grid-cols-2 gap-12 items-center">
                <div class="space-y-6">
                    <h1 class="text-4xl lg:text-6xl font-bold leading-tight">
                        Delicious Food,<br>
                        <span class="text-primary">Delivered Fast</span>
                    </h1>
                    <p class="text-lg text-gray-300 max-w-lg">
                        Order from your favorite local restaurants and get it delivered to your doorstep within minutes.
                    </p>
                    <div class="flex flex-wrap gap-4">
                        <a href="${pageContext.request.contextPath}/menu" 
                           class="bg-primary hover:bg-primaryDark px-8 py-3 rounded-lg font-semibold transition transform hover:scale-105">
                            Order Now
                        </a>
                        <a href="${pageContext.request.contextPath}/register" 
                           class="bg-white/10 hover:bg-white/20 px-8 py-3 rounded-lg font-semibold transition">
                            Register Restaurant
                        </a>
                    </div>
                </div>
                <div class="relative hidden lg:block">
                    <div class="w-96 h-96 mx-auto bg-gradient-to-br from-primary to-orange-400 rounded-full opacity-20 animate-pulse"></div>
                    <img src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=600" 
                         alt="Pizza" 
                         class="absolute inset-0 w-80 h-80 object-cover rounded-2xl shadow-2xl mx-auto">
                </div>
            </div>
        </div>
    </section>

    <!-- Featured Restaurants -->
    <section class="py-16">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center mb-12">
                <h2 class="text-3xl font-bold text-secondary">Featured Restaurants</h2>
                <p class="text-gray-500 mt-2">Discover the best food in your area</p>
            </div>
            
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                <% for(int i = 0; i < 4; i++) { %>
                <div class="bg-white rounded-xl shadow-sm hover:shadow-lg transition overflow-hidden group">
                    <div class="relative h-40">
                        <img src="https://images.unsplash.com/photo-1562564055-71e021d667b4?w=400&h=300&fit=crop" 
                             alt="Restaurant" 
                             class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                        <div class="absolute top-3 right-3 bg-white px-2 py-1 rounded-lg text-sm font-medium text-secondary">
                            ⭐ 4.5
                        </div>
                    </div>
                    <div class="p-4">
                        <h3 class="font-semibold text-lg text-secondary">Restaurant <%= i + 1 %></h3>
                        <p class="text-gray-500 text-sm">Italian • Pizza • Pasta</p>
                        <div class="flex items-center justify-between mt-3 text-sm text-gray-400">
                            <span>15-25 min</span>
                            <span>$2.99 delivery</span>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
    </section>

    <!-- Categories -->
    <section class="py-16 bg-white">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center mb-12">
                <h2 class="text-3xl font-bold text-secondary">Browse by Category</h2>
            </div>
            
            <div class="grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-6 gap-4">
                <% String[] categories = {"Pizza", "Burgers", "Asian", "Mexican", "Indian", "Healthy"}; %>
                <% for(String cat : categories) { %>
                <a href="${pageContext.request.contextPath}/menu?category=<%= cat.toLowerCase() %>" 
                   class="flex flex-col items-center p-6 bg-gray-50 rounded-xl hover:bg-primary hover:text-white transition group">
                    <div class="w-16 h-16 bg-white rounded-full flex items-center justify-center mb-3 group-hover:bg-white/20">
                        <span class="text-2xl">🍕</span>
                    </div>
                    <span class="font-medium"><%= cat %></span>
                </a>
                <% } %>
            </div>
        </div>
    </section>

    <!-- How It Works -->
    <section class="py-16">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center mb-12">
                <h2 class="text-3xl font-bold text-secondary">How It Works</h2>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                <div class="text-center">
                    <div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-2xl">🔍</span>
                    </div>
                    <h3 class="font-semibold text-lg mb-2">1. Browse Restaurants</h3>
                    <p class="text-gray-500">Find your favorite restaurants near you</p>
                </div>
                <div class="text-center">
                    <div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-2xl">🍽️</span>
                    </div>
                    <h3 class="font-semibold text-lg mb-2">2. Order Food</h3>
                    <p class="text-gray-500">Select your favorite dishes and customize</p>
                </div>
                <div class="text-center">
                    <div class="w-16 h-16 bg-primary/10 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-2xl">🚚</span>
                    </div>
                    <h3 class="font-semibold text-lg mb-2">3. Get Delivery</h3>
                    <p class="text-gray-500">Receive your order at your doorstep</p>
                </div>
            </div>
        </div>
    </section>
</div>

<%@ include file="/WEB-INF/components/footer.jsp" %>