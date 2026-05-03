<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    com.foodorder.model.User user = (com.foodorder.model.User) session.getAttribute("loggedUser");
    if(user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - Food Ordering System</title>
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
        <!-- Profile Header -->
        <div class="bg-white rounded-xl shadow-sm p-6 mb-6">
            <div class="flex items-center space-x-4">
                <div class="w-20 h-20 bg-primary rounded-full flex items-center justify-center">
                    <span class="text-3xl text-white font-bold"><%= user.getFullName().substring(0, 1).toUpperCase() %></span>
                </div>
                <div>
                    <h1 class="text-2xl font-bold text-secondary"><%= user.getFullName() %></h1>
                    <p class="text-gray-500"><%= user.getEmail() %></p>
                    <span class="inline-block mt-1 px-3 py-1 text-xs rounded-full bg-primary/10 text-primary capitalize">
                        <%= user.getRole() %>
                    </span>
                </div>
            </div>
        </div>
        
        <!-- Quick Actions -->
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-8">
            <a href="${pageContext.request.contextPath}/orders" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                <div class="w-12 h-12 bg-primary/10 rounded-lg flex items-center justify-center">
                    <span class="text-xl">📦</span>
                </div>
                <div>
                    <h3 class="font-semibold">My Orders</h3>
                    <p class="text-gray-500 text-sm">View order history</p>
                </div>
            </a>
            <a href="${pageContext.request.contextPath}/" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                <div class="w-12 h-12 bg-green-500/10 rounded-lg flex items-center justify-center">
                    <span class="text-xl">🍽️</span>
                </div>
                <div>
                    <h3 class="font-semibold">Order Food</h3>
                    <p class="text-gray-500 text-sm">Browse restaurants</p>
                </div>
            </a>
            <% if(user.isVendor()) { %>
            <a href="${pageContext.request.contextPath}/vendor/dashboard" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                <div class="w-12 h-12 bg-blue-500/10 rounded-lg flex items-center justify-center">
                    <span class="text-xl">🏪</span>
                </div>
                <div>
                    <h3 class="font-semibold">Vendor Panel</h3>
                    <p class="text-gray-500 text-sm">Manage your restaurant</p>
                </div>
            </a>
            <% } else { %>
            <a href="${pageContext.request.contextPath}/register?vendor=true" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                <div class="w-12 h-12 bg-purple-500/10 rounded-lg flex items-center justify-center">
                    <span class="text-xl">➕</span>
                </div>
                <div>
                    <h3 class="font-semibold">Become a Vendor</h3>
                    <p class="text-gray-500 text-sm">Start your restaurant</p>
                </div>
            </a>
            <% } %>
        </div>
        
        <!-- Account Settings -->
        <div class="bg-white rounded-xl shadow-sm p-6">
            <h2 class="text-lg font-semibold mb-4">Account Settings</h2>
            <form action="${pageContext.request.contextPath}/profile" method="post" class="space-y-4">
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
                        <input type="text" name="fullName" value="<%= user.getFullName() %>" 
                               class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                        <input type="email" value="<%= user.getEmail() %>" disabled
                               class="w-full px-4 py-2 border border-gray-200 rounded-lg bg-gray-50 text-gray-500">
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Phone</label>
                        <input type="tel" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>"
                               class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-1">Address</label>
                        <input type="text" name="address" value="<%= user.getAddress() != null ? user.getAddress() : "" %>"
                               class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                    </div>
                </div>
                <div class="pt-2">
                    <button type="submit" class="bg-primary hover:bg-primaryDark text-white px-6 py-2 rounded-lg font-medium transition">
                        Update Profile
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>