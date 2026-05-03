<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Food Ordering System</title>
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
    <div class="text-center px-4">
        <div class="w-24 h-24 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-6">
            <svg class="w-12 h-12 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path>
            </svg>
        </div>
        
        <h1 class="text-4xl font-bold text-secondary mb-2">Oops!</h1>
        <p class="text-gray-500 mb-8">Something went wrong</p>
        
        <% if(request.getAttribute("javax.servlet.error.exception") != null) { %>
        <div class="bg-white rounded-lg shadow-sm p-4 max-w-md mx-auto mb-8 text-left">
            <p class="text-sm text-red-500 font-mono"><%= request.getAttribute("javax.servlet.error.exception") %></p>
        </div>
        <% } %>
        
        <div class="space-y-3">
            <a href="${pageContext.request.contextPath}/" class="inline-block bg-primary hover:bg-primaryDark text-white px-6 py-3 rounded-lg font-medium transition">
                Go to Home
            </a>
            <a href="javascript:history.back()" class="inline-block border border-gray-300 text-gray-700 px-6 py-3 rounded-lg font-medium hover:bg-gray-50 transition ml-2">
                Go Back
            </a>
        </div>
    </div>
    
</body>
</html>