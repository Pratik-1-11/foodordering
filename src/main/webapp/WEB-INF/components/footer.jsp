<%-- Footer Component - Reusable footer --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String contextPath = request.getContextPath();
%>
<footer class="bg-secondary text-white mt-auto">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
            <!-- Brand -->
            <div class="col-span-1 md:col-span-2">
                <div class="flex items-center space-x-2 mb-4">
                    <div class="w-10 h-10 bg-primary rounded-lg flex items-center justify-center">
                        <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path>
                        </svg>
                    </div>
                    <span class="text-xl font-bold">FoodOrder</span>
                </div>
                <p class="text-gray-400 text-sm max-w-md">
                    Your favorite food delivery platform. Order from the best restaurants in your area and get it delivered to your doorstep.
                </p>
            </div>
            
            <!-- Quick Links -->
            <div>
                <h3 class="font-semibold mb-4">Quick Links</h3>
                <ul class="space-y-2 text-gray-400 text-sm">
                    <li><a href="<%= contextPath %>/" class="hover:text-primary transition">Home</a></li>
                    <li><a href="<%= contextPath %>/menu" class="hover:text-primary transition">Menu</a></li>
                    <li><a href="<%= contextPath %>/about" class="hover:text-primary transition">About Us</a></li>
                    <li><a href="<%= contextPath %>/contact" class="hover:text-primary transition">Contact</a></li>
                </ul>
            </div>
            
            <!-- Support -->
            <div>
                <h3 class="font-semibold mb-4">Support</h3>
                <ul class="space-y-2 text-gray-400 text-sm">
                    <li><a href="<%= contextPath %>/faq" class="hover:text-primary transition">FAQ</a></li>
                    <li><a href="<%= contextPath %>/terms" class="hover:text-primary transition">Terms of Service</a></li>
                    <li><a href="<%= contextPath %>/privacy" class="hover:text-primary transition">Privacy Policy</a></li>
                </ul>
            </div>
        </div>
        
        <div class="border-t border-gray-800 mt-8 pt-8 text-center text-gray-400 text-sm">
            <p>&copy; 2026 FoodOrder. All rights reserved.</p>
        </div>
    </div>
</footer>

<!-- Cart Drawer -->
<div id="cart-drawer" class="fixed inset-y-0 right-0 w-full max-w-md bg-white shadow-2xl transform translate-x-full transition-transform duration-300 z-50 flex flex-col">
    <div class="flex items-center justify-between p-4 border-b">
        <h2 class="text-lg font-semibold text-secondary">Your Cart</h2>
        <button onclick="toggleCart()" class="p-2 hover:bg-gray-100 rounded-lg transition">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
        </button>
    </div>
    
    <div id="cart-items" class="flex-1 overflow-y-auto p-4">
        <!-- Empty State -->
        <div id="cart-empty" class="flex flex-col items-center justify-center h-full text-gray-400">
            <svg class="w-16 h-16 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 8a2 2 0 100-4 2 2 0 000 4z"></path>
            </svg>
            <p class="text-center">Your cart is empty</p>
            <a href="<%= contextPath %>/menu" class="text-primary hover:text-primaryDark mt-2 font-medium">Browse Menu</a>
        </div>
    </div>
    
    <div id="cart-footer" class="border-t p-4 hidden">
        <div class="flex justify-between mb-2">
            <span class="text-gray-600">Subtotal</span>
            <span class="font-semibold" id="cart-subtotal">$0.00</span>
        </div>
        <div class="flex justify-between mb-4">
            <span class="text-gray-600">Delivery</span>
            <span class="font-semibold">$2.99</span>
        </div>
        <div class="flex justify-between mb-4 text-lg font-bold">
            <span>Total</span>
            <span id="cart-total">$2.99</span>
        </div>
        <a href="<%= contextPath %>/checkout" class="block w-full bg-primary hover:bg-primaryDark text-white text-center py-3 rounded-lg font-semibold transition">
            Proceed to Checkout
        </a>
    </div>
</div>

<!-- Cart Overlay -->
<div id="cart-overlay" onclick="toggleCart()" class="fixed inset-0 bg-black bg-opacity-50 hidden z-40"></div>

<script>
function toggleCart() {
    const drawer = document.getElementById('cart-drawer');
    const overlay = document.getElementById('cart-overlay');
    drawer.classList.toggle('translate-x-full');
    overlay.classList.toggle('hidden');
}

function toggleMobileMenu() {
    document.getElementById('mobile-menu').classList.toggle('hidden');
}

// Cart functionality (minimal JS)
let cart = [];

function addToCart(item) {
    cart.push(item);
    updateCartUI();
}

function updateCartUI() {
    const count = cart.length;
    document.getElementById('cart-count').textContent = count;
    
    const empty = document.getElementById('cart-empty');
    const footer = document.getElementById('cart-footer');
    
    if (count === 0) {
        empty.classList.remove('hidden');
        footer.classList.add('hidden');
    } else {
        empty.classList.add('hidden');
        footer.classList.remove('hidden');
    }
}
</script>