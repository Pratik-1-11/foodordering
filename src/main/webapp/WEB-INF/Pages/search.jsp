<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Results - Food Ordering System</title>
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
        <% String query = (String) request.getAttribute("query"); %>
        
        <!-- Search Header -->
        <div class="mb-8">
            <form action="${pageContext.request.contextPath}/search" method="get" class="flex gap-2">
                <div class="flex-1 relative">
                    <input type="text" name="q" value="<%= query != null ? query : "" %>" 
                           placeholder="Search restaurants, food..."
                           class="w-full px-4 py-3 pl-12 border border-gray-200 rounded-xl focus:ring-2 focus:ring-primary focus:border-primary outline-none shadow-sm">
                    <svg class="w-5 h-5 absolute left-4 top-1/2 -translate-y-1/2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
                    </svg>
                </div>
                <button type="submit" class="bg-primary hover:bg-primaryDark text-white px-6 py-3 rounded-xl font-medium transition">
                    Search
                </button>
            </form>
            <p class="mt-3 text-gray-500">
                <% Integer totalResults = (Integer) request.getAttribute("totalResults"); %>
                <% if(totalResults != null) { %>
                Found <%= totalResults %> results for "<%= query %>"
                <% } %>
            </p>
        </div>
        
        <% if(query != null && totalResults != null && totalResults > 0) { %>
        
        <!-- Restaurants -->
        <% java.util.List<com.foodorder.model.Restaurant> restaurants = (java.util.List<com.foodorder.model.Restaurant>) request.getAttribute("restaurants"); %>
        <% if(restaurants != null && !restaurants.isEmpty()) { %>
        <div class="mb-8">
            <h2 class="text-lg font-semibold text-secondary mb-4">Restaurants</h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                <% for(com.foodorder.model.Restaurant r : restaurants) { %>
                <a href="${pageContext.request.contextPath}/menu?restaurant=<%= r.getId() %>" class="bg-white rounded-xl shadow-sm hover:shadow-lg transition overflow-hidden group">
                    <div class="relative h-32">
                        <img src="<%= r.getImageUrl() != null ? r.getImageUrl() : "https://via.placeholder.com/400x200" %>" 
                             alt="<%= r.getName() %>" 
                             class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                        <div class="absolute top-2 right-2 bg-white px-2 py-1 rounded-lg text-sm font-medium text-secondary">
                            ⭐ <%= r.getRating() %>
                        </div>
                    </div>
                    <div class="p-4">
                        <h3 class="font-semibold text-lg mb-1"><%= r.getName() %></h3>
                        <p class="text-gray-500 text-sm"><%= r.getDeliveryTime() %> • $<%= r.getDeliveryFee() %> delivery</p>
                    </div>
                </a>
                <% } %>
            </div>
        </div>
        <% } %>
        
        <!-- Menu Items -->
        <% java.util.List<com.foodorder.model.MenuItem> menuItems = (java.util.List<com.foodorder.model.MenuItem>) request.getAttribute("menuItems"); %>
        <% if(menuItems != null && !menuItems.isEmpty()) { %>
        <div>
            <h2 class="text-lg font-semibold text-secondary mb-4">Menu Items</h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                <% for(com.foodorder.model.MenuItem item : menuItems) { %>
                <div class="bg-white rounded-xl shadow-sm hover:shadow-lg transition overflow-hidden group">
                    <div class="relative h-32">
                        <img src="<%= item.getImageUrl() != null ? item.getImageUrl() : "https://via.placeholder.com/400x200" %>" 
                             alt="<%= item.getName() %>" 
                             class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                    </div>
                    <div class="p-4">
                        <h3 class="font-semibold text-lg mb-1"><%= item.getName() %></h3>
                        <p class="text-gray-500 text-sm"><%= item.getRestaurantName() %></p>
                        <div class="flex items-center justify-between mt-2">
                            <span class="text-xl font-bold text-primary">$<%= item.getPrice() %></span>
                            <button onclick="addToCart({id: <%= item.getId() %>, name: '<%= item.getName() %>', price: <%= item.getPrice() %>})" 
                                    class="bg-primary hover:bg-primaryDark text-white w-8 h-8 rounded-lg flex items-center justify-center transition">
                                <span>+</span>
                            </button>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
        <% } %>
        
        <% } else if(query != null) { %>
        <!-- No Results -->
        <div class="bg-white rounded-xl shadow-sm p-12 text-center">
            <svg class="w-16 h-16 text-gray-300 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
            </svg>
            <h2 class="text-lg font-semibold text-gray-600 mb-2">No Results Found</h2>
            <p class="text-gray-500 mb-6">Try searching for something else</p>
            <a href="${pageContext.request.contextPath}/" class="inline-block bg-primary hover:bg-primaryDark text-white px-6 py-2 rounded-lg font-medium transition">
                Go to Home
            </a>
        </div>
        <% } %>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>