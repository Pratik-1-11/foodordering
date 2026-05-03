<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu - Food Ordering System</title>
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
    
    <%-- Use header component --%>
    <jsp:include page="/WEB-INF/components/header.jsp" />
    
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="flex flex-col lg:flex-row gap-8">
            
            <!-- Category Sidebar -->
            <aside class="w-full lg:w-64 shrink-0">
                <div class="bg-white rounded-xl shadow-sm p-4 sticky top-24">
                    <h2 class="font-semibold text-lg mb-4">Categories</h2>
                    <ul class="space-y-1">
                        <li>
                            <a href="${pageContext.request.contextPath}/menu" 
                               class="flex items-center space-x-3 px-3 py-2 rounded-lg bg-primary text-white">
                                <span>🍽️</span>
                                <span>All Items</span>
                            </a>
                        </li>
                        <%
                            String[] categories = {"Popular", "Pizza", "Burgers", "Asian", "Mexican", "Indian", "Drinks", "Desserts"};
                            for(String cat : categories) {
                        %>
                        <li>
                            <a href="${pageContext.request.contextPath}/menu?category=<%= cat.toLowerCase() %>" 
                               class="flex items-center space-x-3 px-3 py-2 rounded-lg hover:bg-gray-50 text-gray-600 transition">
                                <span>🍕</span>
                                <span><%= cat %></span>
                            </a>
                        </li>
                        <% } %>
                    </ul>
                </div>
            </aside>
            
            <!-- Food Grid -->
            <main class="flex-1">
                <div class="flex items-center justify-between mb-6">
                    <h1 class="text-2xl font-bold text-secondary">Popular Items</h1>
                    <div class="flex items-center space-x-2">
                        <input type="text" placeholder="Search food..." 
                               class="px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                    </div>
                </div>
                
                <div class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-3 gap-6">
                    <% for(int i = 0; i < 9; i++) { %>
                    <div class="bg-white rounded-xl shadow-sm hover:shadow-lg transition overflow-hidden group">
                        <div class="relative h-48">
                            <img src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&h=300&fit=crop" 
                                 alt="Food" 
                                 class="w-full h-full object-cover group-hover:scale-110 transition duration-500">
                            <button onclick="addToCart({id: <%= i %>, name: 'Item <%= i+1 %>', price: 12.99})" 
                                    class="absolute bottom-3 right-3 bg-primary hover:bg-primaryDark text-white w-10 h-10 rounded-full flex items-center justify-center transition transform hover:scale-110">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
                                </svg>
                            </button>
                        </div>
                        <div class="p-4">
                            <h3 class="font-semibold text-lg mb-1">Delicious Item <%= i + 1 %></h3>
                            <p class="text-gray-500 text-sm mb-2">Lorem ipsum dolor sit amet, consectetur adipiscing elit.</p>
                            <div class="flex items-center justify-between">
                                <span class="text-xl font-bold text-primary">$<%= 12 + i %>.99</span>
                                <div class="flex items-center space-x-1">
                                    <button class="w-8 h-8 border border-gray-200 rounded-lg flex items-center justify-center hover:bg-gray-50">-</button>
                                    <span class="w-8 text-center">0</span>
                                    <button class="w-8 h-8 border border-gray-200 rounded-lg flex items-center justify-center hover:bg-gray-50">+</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            </main>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>