<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed - Food Ordering System</title>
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
    <jsp:include page="/WEB-INF/components/header.jsp" />
    
    <div class="max-w-md mx-auto mt-16 text-center px-4">
        <div class="bg-white rounded-2xl shadow-xl p-8">
            <div class="w-20 h-20 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-6">
                <svg class="w-10 h-10 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
            </div>
            
            <h1 class="text-2xl font-bold text-secondary mb-2">Order Confirmed!</h1>
            <p class="text-gray-500 mb-6">Thank you for your order. We're preparing it now.</p>
            
            <% if(request.getAttribute("orderNumber") != null) { %>
            <div class="bg-gray-50 rounded-lg p-4 mb-6">
                <p class="text-sm text-gray-500">Order Number</p>
                <p class="text-xl font-bold text-primary"><%= request.getAttribute("orderNumber") %></p>
            </div>
            <% } %>
            
            <% if(request.getAttribute("success") != null) { %>
            <div class="mb-4 p-3 bg-green-50 border border-green-200 rounded-lg">
                <p class="text-green-600 text-sm"><%= request.getAttribute("success") %></p>
            </div>
            <% } %>
            
            <div class="space-y-3">
                <a href="${pageContext.request.contextPath}/orders" 
                   class="block w-full bg-primary hover:bg-primaryDark text-white py-3 rounded-lg font-semibold transition">
                    View My Orders
                </a>
                <a href="${pageContext.request.contextPath}/" 
                   class="block w-full border border-gray-300 text-gray-700 py-3 rounded-lg font-semibold hover:bg-gray-50 transition">
                    Back to Home
                </a>
            </div>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>