<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - Food Ordering System</title>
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
    
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <h1 class="text-2xl font-bold text-secondary mb-8">Checkout</h1>
        
        <div class="grid lg:grid-cols-2 gap-8">
            <!-- Checkout Form -->
            <div class="space-y-6">
                <!-- Delivery Info -->
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <h2 class="font-semibold text-lg mb-4 flex items-center space-x-2">
                        <span>📍</span>
                        <span>Delivery Information</span>
                    </h2>
                    <form class="space-y-4">
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">First Name</label>
                                <input type="text" required 
                                       class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Last Name</label>
                                <input type="text" required 
                                       class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                            </div>
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Address</label>
                            <input type="text" required 
                                   class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                        </div>
                        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">City</label>
                                <input type="text" required 
                                       class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">State</label>
                                <input type="text" required 
                                       class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">ZIP Code</label>
                                <input type="text" required 
                                       class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                            </div>
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
                            <input type="tel" required 
                                   class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none">
                        </div>
                    </form>
                </div>
                
                <!-- Payment Method -->
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <h2 class="font-semibold text-lg mb-4 flex items-center space-x-2">
                        <span>💳</span>
                        <span>Payment Method</span>
                    </h2>
                    <div class="space-y-3">
                        <label class="flex items-center p-4 border border-primary rounded-lg cursor-pointer">
                            <input type="radio" name="payment" checked class="text-primary">
                            <span class="ml-3">💵 Cash on Delivery</span>
                        </label>
                        <label class="flex items-center p-4 border border-gray-200 rounded-lg cursor-pointer hover:border-gray-300">
                            <input type="radio" name="payment" class="text-primary">
                            <span class="ml-3">💳 Credit/Debit Card</span>
                        </label>
                    </div>
                </div>
                
                <!-- Order Notes -->
                <div class="bg-white rounded-xl shadow-sm p-6">
                    <h2 class="font-semibold text-lg mb-4">Order Notes</h2>
                    <textarea placeholder="Special instructions for your order..." 
                              class="w-full px-4 py-2 border border-gray-200 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary outline-none h-24 resize-none"></textarea>
                </div>
            </div>
            
            <!-- Order Summary -->
            <div>
                <div class="bg-white rounded-xl shadow-sm p-6 sticky top-24">
                    <h2 class="font-semibold text-lg mb-4">Order Summary</h2>
                    <div class="space-y-4 mb-6">
                        <div class="flex items-center space-x-3 pb-4 border-b">
                            <img src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=100" 
                                 class="w-16 h-16 rounded-lg object-cover">
                            <div class="flex-1">
                                <h3 class="font-medium">Pizza Margherita</h3>
                                <p class="text-gray-500 text-sm">Medium • Tomato • Mozzarella</p>
                            </div>
                            <span class="font-medium">$14.99</span>
                        </div>
                        <div class="flex items-center space-x-3">
                            <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=100" 
                                 class="w-16 h-16 rounded-lg object-cover">
                            <div class="flex-1">
                                <h3 class="font-medium">Classic Burger</h3>
                                <p class="text-gray-500 text-sm">Large • Extra Cheese</p>
                            </div>
                            <span class="font-medium">$12.99</span>
                        </div>
                    </div>
                    <div class="space-y-2 border-t pt-4">
                        <div class="flex justify-between text-gray-600">
                            <span>Subtotal</span>
                            <span>$27.98</span>
                        </div>
                        <div class="flex justify-between text-gray-600">
                            <span>Delivery Fee</span>
                            <span>$2.99</span>
                        </div>
                        <div class="flex justify-between text-gray-600">
                            <span>Tax</span>
                            <span>$2.10</span>
                        </div>
                        <div class="flex justify-between text-lg font-bold pt-2 border-t">
                            <span>Total</span>
                            <span class="text-primary">$33.07</span>
                        </div>
                    </div>
                    <button class="w-full bg-primary hover:bg-primaryDark text-white py-3 rounded-lg font-semibold mt-6 transition">
                        Place Order
                    </button>
                </div>
            </div>
        </div>
    </div>
    
    <jsp:include page="/WEB-INF/components/footer.jsp" />
    
</body>
</html>