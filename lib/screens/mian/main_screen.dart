import 'package:flutter/material.dart';
import 'package:pharmacy/screens/home/home_screen.dart';
import 'package:pharmacy/screens/favorite/favorites_screen.dart';
import 'package:pharmacy/screens/cart/cart_screen.dart';
import 'package:pharmacy/screens/order/order_screen.dart';
import 'package:pharmacy/screens/profile/profile_screen.dart';
import 'package:provider/provider.dart';
import 'package:pharmacy/providers/favorites_provider.dart';
import 'package:pharmacy/providers/cart_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Create the screens list inside build or as a method
  List<Widget> get _screens => [
    const HomeScreen(),
    const FavoritesScreen(),
    const CartScreen(),
    const OrdersScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      body: Stack(
        children: [
          // Current Screen
          IndexedStack(index: _currentIndex, children: _screens),

          // Floating Bottom Navigation Bar
          Positioned(
            bottom: 10,
            left: 24,
            right: 24,
            child: Container(
              height: 75,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    assetPath: 'assets/icons/person_icon.png',
                    index: 4,
                  ),
                  _buildNavItem(
                    assetPath: 'assets/icons/time_icon.png',
                    index: 3,
                  ),
                  _buildNavItem(
                    assetPath: 'assets/icons/cart_icon.png',
                    index: 2,
                  ),
                  _buildNavItem(
                    assetPath: 'assets/icons/heart_icon.png',
                    index: 1,
                  ),
                  _buildNavItem(
                    assetPath: 'assets/icons/home_icon.png',
                    index: 0,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({required String assetPath, required int index}) {
    bool isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        padding: isActive
            ? const EdgeInsets.symmetric(horizontal: 20, vertical: 10)
            : const EdgeInsets.all(10),
        decoration: isActive
            ? BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF014d4d), Color(0xFF00897B)],
                  begin: Alignment.bottomRight,
                  end: Alignment.topLeft,
                ),
                borderRadius: BorderRadius.circular(30),
              )
            : null,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Image.asset(
              assetPath,
              color: isActive ? Colors.white : Colors.grey[400],
              width: 24,
              height: 24,
            ),
            if (index == 1) // Favorites index
              Consumer<FavoritesProvider>(
                builder: (context, favoritesProvider, child) {
                  final count = favoritesProvider.favoritesCount;
                  if (count == 0) return const SizedBox.shrink();
                  return Positioned(
                    top: -8,
                    right: -8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '$count',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            if (index == 2) // Cart index
              Consumer<CartProvider>(
                builder: (context, cartProvider, child) {
                  final count = cartProvider.itemCount;
                  if (count == 0) return const SizedBox.shrink();
                  return Positioned(
                    top: -8,
                    right: -8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFF01C9AF),
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xFF014d4d), Color(0xFF00897B)],
                          begin: Alignment.bottomRight,
                          end: Alignment.topLeft,
                        ),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '$count',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
