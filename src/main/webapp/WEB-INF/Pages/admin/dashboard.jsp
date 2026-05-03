<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    com.foodorder.model.User user = (com.foodorder.model.User) session.getAttribute("loggedUser");
    if(user == null || !user.isAdmin()) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Food Ordering System</title>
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
<body class="bg-gray-100">
    
    <div class="flex min-h-screen">
        <!-- Sidebar -->
        <aside id="sidebar" class="w-64 bg-secondary text-white fixed inset-y-left z-30 transition-transform duration-300">
            <div class="p-6">
                <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-2">
                    <div class="w-10 h-10 bg-primary rounded-lg flex items-center justify-center">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                        </svg>
                    </div>
                    <span class="text-xl font-bold">FoodOrder</span>
                </a>
            </div>
            
            <nav class="px-4 space-y-1">
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="flex items-center space-x-3 px-4 py-3 bg-primary rounded-lg">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z"></path>
                    </svg>
                    <span>Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/orders" class="flex items-center space-x-3 px-4 py-3 hover:bg-white/10 rounded-lg transition">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
                    </svg>
                    <span>Orders</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/menu" class="flex items-center space-x-3 px-4 py-3 hover:bg-white/10 rounded-lg transition">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                    </svg>
                    <span>Menu Items</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/restaurants" class="flex items-center space-x-3 px-4 py-3 hover:bg-white/10 rounded-lg transition">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                    </svg>
                    <span>Restaurants</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin/users" class="flex items-center space-x-3 px-4 py-3 hover:bg-white/10 rounded-lg transition">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path>
                    </svg>
                    <span>Users</span>
                </a>
            </nav>
            
            <div class="absolute bottom-0 left-0 right-0 p-4">
                <a href="${pageContext.request.contextPath}/logout" class="flex items-center space-x-3 px-4 py-3 hover:bg-red-500/20 rounded-lg transition text-red-400">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path>
                    </svg>
                    <span>Logout</span>
                </a>
            </div>
        </aside>
        
        <!-- Main Content -->
        <main class="flex-1 ml-0 lg:ml-64 p-8">
            <!-- Header -->
            <header class="flex items-center justify-between mb-8">
                <div>
                    <h1 class="text-2xl font-bold text-secondary">Dashboard</h1>
                    <p class="text-gray-500">Welcome back, <%= user.getFullName() %></p>
                </div>
                <button onclick="toggleSidebar()" class="lg:hidden p-2 bg-white rounded-lg shadow-sm">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                    </svg>
                </button>
            </header>
            
            <!-- Stats Cards -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-gray-500 text-sm">Total Orders</p>
                            <p class="text-2xl font-bold text-secondary">156</p>
                        </div>
                        <div class="w-12 h-12 bg-primary/10 rounded-lg flex items-center justify-center">
                            <span class="text-xl">📦</span>
                        </div>
                    </div>
                    <p class="text-green-500 text-sm mt-2 flex items-center">
                        <span>↑ 12%</span>
                        <span class="text-gray-400 ml-1">vs last week</span>
                    </p>
                </div>
                
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-gray-500 text-sm">Revenue</p>
                            <p class="text-2xl font-bold text-secondary">$4,280</p>
                        </div>
                        <div class="w-12 h-12 bg-green-500/10 rounded-lg flex items-center justify-center">
                            <span class="text-xl">💰</span>
                        </div>
                    </div>
                    <p class="text-green-500 text-sm mt-2 flex items-center">
                        <span>↑ 8%</span>
                        <span class="text-gray-400 ml-1">vs last week</span>
                    </p>
                </div>
                
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-gray-500 text-sm">Customers</p>
                            <p class="text-2xl font-bold text-secondary">89</p>
                        </div>
                        <div class="w-12 h-12 bg-blue-500/10 rounded-lg flex items-center justify-center">
                            <span class="text-xl">👥</span>
                        </div>
                    </div>
                    <p class="text-green-500 text-sm mt-2 flex items-center">
                        <span>↑ 5%</span>
                        <span class="text-gray-400 ml-1">vs last week</span>
                    </p>
                </div>
                
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-gray-500 text-sm">Active Restaurants</p>
                            <p class="text-2xl font-bold text-secondary">12</p>
                        </div>
                        <div class="w-12 h-12 bg-purple-500/10 rounded-lg flex items-center justify-center">
                            <span class="text-xl">🏪</span>
                        </div>
                    </div>
                    <p class="text-gray-400 text-sm mt-2">2 pending approval</p>
                </div>
            </div>
            
            <!-- Orders Table -->
            <div class="bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="p-6 border-b flex items-center justify-between">
                    <h2 class="font-semibold text-lg">Recent Orders</h2>
                    <a href="${pageContext.request.contextPath}/admin/orders" class="text-primary hover:text-primaryDark text-sm">View All</a>
                </div>
                <div class="overflow-x-auto">
                    <table class="w-full">
                        <thead class="bg-gray-50">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Order ID</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Customer</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Items</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Total</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-100">
                            <% for(int i = 0; i < 5; i++) { %>
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 text-sm font-medium">#ORD-<%= 1000 + i %></td>
                                <td class="px-6 py-4 text-sm">John Doe</td>
                                <td class="px-6 py-4 text-sm text-gray-500">2 items</td>
                                <td class="px-6 py-4 text-sm font-medium">$<%= 25 + i*5 %>.99</td>
                                <td class="px-6 py-4">
                                    <span class="px-2 py-1 text-xs rounded-full bg-green-100 text-green-700">Completed</span>
                                </td>
                                <td class="px-6 py-4 text-sm text-gray-500">May <%= 2-i %>, 2026</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <!-- Quick Actions -->
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-6 mt-8">
                <a href="${pageContext.request.contextPath}/admin/menu/new" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                    <div class="w-12 h-12 bg-primary/10 rounded-lg flex items-center justify-center">
                        <span class="text-xl">➕</span>
                    </div>
                    <div>
                        <h3 class="font-semibold">Add Menu Item</h3>
                        <p class="text-gray-500 text-sm">Add new dish to menu</p>
                    </div>
                </a>
                <a href="${pageContext.request.contextPath}/admin/orders" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                    <div class="w-12 h-12 bg-blue-500/10 rounded-lg flex items-center justify-center">
                        <span class="text-xl">📋</span>
                    </div>
                    <div>
                        <h3 class="font-semibold">Manage Orders</h3>
                        <p class="text-gray-500 text-sm">View and update orders</p>
                    </div>
                </a>
                <a href="${pageContext.request.contextPath}/admin/users" class="bg-white rounded-xl shadow-sm p-6 flex items-center space-x-4 hover:shadow-md transition">
                    <div class="w-12 h-12 bg-purple-500/10 rounded-lg flex items-center justify-center">
                        <span class="text-xl">📊</span>
                    </div>
                    <div>
                        <h3 class="font-semibold">View Reports</h3>
                        <p class="text-gray-500 text-sm">Sales analytics</p>
                    </div>
                </a>
            </div>
        </main>
    </div>
    
    <script>
        function toggleSidebar() {
            const sidebar = document.getElementById('sidebar');
            sidebar.classList.toggle('-translate-x-full');
        }
    </script>
    
</body>
</html>