<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Food Ordering System</title>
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
<body class="bg-gray-50 min-h-screen flex items-center justify-center">
    
    <div class="w-full max-w-md mx-4">
        <div class="bg-white rounded-2xl shadow-xl overflow-hidden">
            <!-- Decorative top bar -->
            <div class="h-2 bg-gradient-to-r from-primary to-orange-400"></div>
            
            <div class="p-8">
                <!-- Logo/Brand -->
                <div class="text-center mb-8">
                    <h1 class="text-2xl font-bold text-secondary">Welcome Back</h1>
                    <p class="text-gray-500 mt-1">Sign in to continue ordering</p>
                </div>
                
                <!-- Error/Success Messages -->
                <% if(request.getAttribute("error") != null) { %>
                    <div class="mb-4 p-3 bg-red-50 border border-red-200 rounded-lg">
                        <p class="text-red-600 text-sm text-center"><%= request.getAttribute("error") %></p>
                    </div>
                <% } %>
                
                <% if(request.getAttribute("success") != null) { %>
                    <div class="mb-4 p-3 bg-green-50 border border-green-200 rounded-lg">
                        <p class="text-green-600 text-sm text-center"><%= request.getAttribute("success") %></p>
                    </div>
                <% } %>
                
                <% if(request.getParameter("logout") != null) { %>
                    <div class="mb-4 p-3 bg-green-50 border border-green-200 rounded-lg">
                        <p class="text-green-600 text-sm text-center">You have been logged out.</p>
                    </div>
                <% } %>
                
                <!-- Login Form -->
                <form action="${pageContext.request.contextPath}/login" method="post" class="space-y-5">
                    <div>
                        <label for="email" class="block text-sm font-medium text-gray-700 mb-1">Email Address</label>
                        <input 
                            type="email" 
                            id="email" 
                            name="email" 
                            required
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none transition"
                            placeholder="you@example.com"
                        >
                    </div>
                    
                    <div>
                        <label for="password" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                        <input 
                            type="password" 
                            id="password" 
                            name="password" 
                            required
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none transition"
                            placeholder="••••••••"
                        >
                    </div>
                    
                    <button 
                        type="submit"
                        class="w-full bg-primary hover:bg-primaryDark text-white font-semibold py-3 px-4 rounded-lg transition duration-200 transform hover:scale-[1.02] active:scale-[0.98]"
                    >
                        Sign In
                    </button>
                </form>
                
                <!-- Register Link -->
                <p class="mt-6 text-center text-gray-600">
                    Don't have an account? 
                    <a href="${pageContext.request.contextPath}/register" class="text-primary hover:text-primaryDark font-medium transition">
                        Register here
                    </a>
                </p>
            </div>
        </div>
    </div>
    
</body>
</html>