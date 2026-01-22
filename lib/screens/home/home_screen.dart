import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/providers/cart_provider.dart';
import 'package:pharmacy/providers/favorites_provider.dart';
import 'package:pharmacy/screens/category/category_detail_screen.dart';
import 'package:pharmacy/screens/category/category_screen.dart';
import 'package:pharmacy/screens/location_selection/location_selection_screen.dart';
import 'package:pharmacy/screens/produ_detail/product_detail_screen.dart';
import 'package:pharmacy/screens/widgets/custom_snackbar.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'تم توفر الدواء الذي طلبت إشعاراً به: فيتامين D3',
      'time': 'منذ 1 ساعة',
      'icon': Icons.notifications_none,
      'isProduct': true,
    },
    {
      'title': 'تم توصيل طلبك بنجاح. شكراً لاستخدامك Pharmazol!',
      'time': 'منذ 3 ساعة',
      'icon': Icons.inventory_2_outlined,
      'isProduct': false,
    },
    {
      'title': 'عرض خاص! احصل على خصم 20% على جميع منتجات العناية',
      'time': 'منذ 1 يوم',
      'icon': Icons.verified_outlined,
      'isProduct': false,
    },
  ];

  final List<Map<String, String>> _promoItems = [
    {
      'title': 'منتجات الشعر فاخرة',
      'subtitle': 'عرض خاص للشراء الأول',
      'discount': '20 % خصم',
      'image':
          'https://images.pexels.com/photos/3993212/pexels-photo-3993212.jpeg?auto=compress&cs=tinysrgb&w=800',
    },
    {
      'title': 'منتجات العناية بالبشرة',
      'subtitle': 'مجموعة فاخرة للعناية بالبشرة',
      'discount': '25 % خصم',
      'image':
          'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=800',
    },
    {
      'title': 'باقة الفيتامينات',
      'subtitle': 'صحة وحيوية يومية',
      'discount': '15 % خصم',
      'image':
          'https://images.pexels.com/photos/3683041/pexels-photo-3683041.jpeg?auto=compress&cs=tinysrgb&w=800',
    },
  ];

  final List<Map<String, dynamic>> _bestSellers = [
    {
      'title': 'أقراص تسكين الألم',
      'price': '12.99',
      'rating': '4.8',
      'reviews': '120',
      'image':
          'https://images.pexels.com/photos/3683098/pexels-photo-3683098.jpeg?auto=compress&cs=tinysrgb&w=600',
    },
    {
      'title': 'فيتامين D3',
      'price': '18.99',
      'rating': '4.9',
      'reviews': '95',
      'image':
          'https://images.pexels.com/photos/4386466/pexels-photo-4386466.jpeg?auto=compress&cs=tinysrgb&w=600',
    },
    {
      'title': 'غسول للبشرة',
      'price': '24.50',
      'rating': '4.7',
      'reviews': '210',
      'image':
          'https://images.pexels.com/photos/3762879/pexels-photo-3762879.jpeg?auto=compress&cs=tinysrgb&w=600',
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentPage < _promoItems.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              // Header: Location and Notifications
              _buildHeader(),
              const SizedBox(height: 30),

              // Search Bar
              _buildSearchBar(),
              const SizedBox(height: 25),

              // Promo Banner Carousel
              _buildPromoCarousel(),
              const SizedBox(height: 10),

              // Slider Dots
              _buildSliderDots(),
              const SizedBox(height: 30),

              // Categories
              _buildCategoriesSection(),
              const SizedBox(height: 30),

              // Flash Sale Banner
              _buildFlashSaleBanner(),
              const SizedBox(height: 30),

              // Best Sellers Section
              _buildBestSellersSection(),
              const SizedBox(height: 30),

              // Perfume Banner
              _buildPerfumeBanner(),
              const SizedBox(height: 120), // Bottom Nav Spacer
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Notification Bell
          InkWell(
            onTap: () => _showNotificationOverlay(context),
            borderRadius: BorderRadius.circular(25),
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/icons/notification_icon.png',
                    width: 25,
                    height: 25,
                    color: const Color(0xFF004D40),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 15,
                      height: 15,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00C4A4),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Location Picker
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LocationSelectionScreen(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(25),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 15,
                    color: Colors.black87,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'الرياض، السعودية',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF004D40),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: TextField(
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: '...ابحث بالاسم التجاري، الاسم العلمي أو الاستخدام',
                  hintStyle: GoogleFonts.inter(
                    color: Colors.grey[400],
                    fontSize: 13,
                  ),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: const Color(0xFF003D34),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.tune, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCarousel() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: SizedBox(
        height: 180,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: _promoItems.length,
              itemBuilder: (context, index) {
                return _buildPromoItem(_promoItems[index]);
              },
            ),
            // Back Arrow Button on the edge
            Positioned(
              left: -15,
              top: 70,
              child: GestureDetector(
                onTap: () {
                  if (_currentPage > 0) {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(0xFF004D40),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoItem(Map<String, String> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF003D34), Color(0xFF00AD98)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          // Image on the RIGHT
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 170,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: _buildNetworkImage(item['image']!, fit: BoxFit.cover),
            ),
          ),
          // Text/Button on the LEFT
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(
                right: 170,
              ), // Leave space for image
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      item['discount']!,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          item['title']!,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['subtitle']!,
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, bottom: 20),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              title: item['title']!,
                              image: item['image']!,
                              price: '0.00',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          Loc.tr(AppStrings.shopNow),
                          style: GoogleFonts.inter(
                            color: const Color(0xFF004D40),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_promoItems.length, (index) {
        bool isActive = index == _currentPage;
        return Container(
          width: isActive ? 25 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isActive ? const Color(0xFF003D34) : Colors.grey[300],
          ),
        );
      }),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Loc.tr(AppStrings.viewAll),
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF00AD98),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                Loc.tr(AppStrings.categories),
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF004D40),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(right: 24.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Row(
              children: [
                _buildCategoryItem(
                  'الفيتامينات',
                  Icons.medication_outlined,
                  Colors.orange,
                ),
                const SizedBox(width: 24),
                _buildCategoryItem(
                  'العناية',
                  Icons.opacity,
                  const Color(0xFFFF2D6F),
                ),
                const SizedBox(width: 24),
                _buildCategoryItem(
                  'أطفال',
                  Icons.child_care,
                  Colors.deepPurpleAccent,
                ),
                const SizedBox(width: 24),
                _buildCategoryItem('المسكنات', Icons.bolt, Colors.red),
                const SizedBox(width: 24),
                _buildCategoryItem(
                  'النظافة',
                  Icons.shield_outlined,
                  Colors.cyan,
                ),
                const SizedBox(width: 24),
                _buildCategoryItem(
                  'المضادات',
                  Icons.vaccines_rounded,
                  Colors.teal,
                ),
                const SizedBox(width: 24),
                _buildCategoryItem(
                  'السكري',
                  Icons.monitor_heart_rounded,
                  Colors.blue,
                ),
                const SizedBox(width: 24),
                _buildCategoryItem('القلب', Icons.favorite_rounded, Colors.red),
                const SizedBox(width: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFlashSaleBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        height: 260,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(40)),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: _buildNetworkImage(
                'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=800',
                fit: BoxFit.cover,
              ),
            ),
            // Blur Effect
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                child: Container(color: Colors.black.withOpacity(0.1)),
              ),
            ),
            // Dark Gradient Overlay for readability
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    end: Alignment.topLeft,
                    colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF2D6F),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.auto_awesome_outlined,
                              color: Colors.white,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              Loc.tr(AppStrings.specialOffer),
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          Loc.tr(AppStrings.discountUpTo),
                          style: GoogleFonts.inter(
                            color: const Color(0xFF004D40),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    Loc.tr(AppStrings.beautyWorld),

                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Loc.tr(AppStrings.beautyDescription),
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CategoryScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.auto_awesome_outlined,
                            color: Color(0xFF004D40),
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            Loc.tr(AppStrings.shopNow),
                            style: GoogleFonts.inter(
                              color: const Color(0xFF004D40),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBestSellersSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Loc.tr(AppStrings.viewAll),
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF00AD98),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                Loc.tr(AppStrings.bestSeller),
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF004D40),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _bestSellers.length,
            itemBuilder: (context, index) {
              return _buildProductCard(_bestSellers[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              title: product['title'],
              image: product['image'],
              price: product['price'],
              rating: product['rating'],
              reviews: product['reviews'].toString(),
            ),
          ),
        );
      },
      child: Container(
        width: 170,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Image and Wishlist
            Padding(
              padding: const EdgeInsets.all(12),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      height: 140,
                      width: double.infinity,
                      child: _buildNetworkImage(
                        product['image'],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Consumer<FavoritesProvider>(
                      builder: (context, favoritesProvider, child) {
                        final isFav = favoritesProvider.isFavorite(
                          product['title'],
                        );
                        return GestureDetector(
                          onTap: () {
                            favoritesProvider.toggleFavorite(product);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isFav
                                  ? const Color(0xFFFFECEC)
                                  : Colors.white.withOpacity(0.7),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_outline,
                              size: 18,
                              color: isFav ? Colors.red : Colors.grey[700],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () {
                        context.read<CartProvider>().addItem(
                          productId: product['title'],
                          title: product['title'],
                          image: product['image'],
                          price: double.parse(product['price']),
                        );
                        showCustomSnackBar(
                          context: context,
                          message:
                              '${Loc.tr(AppStrings.addedToCart)}${product['title']}',
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFF003D34),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    product['title'],
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF004D40),
                    ),
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '(${product['reviews']})',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        product['rating'],
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFD700),
                        size: 14,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        Loc.tr(AppStrings.currencySar),

                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF00AD98),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        product['price'],
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF004D40),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerfumeBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        height: 340,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(40)),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: _buildNetworkImage(
                'https://images.pexels.com/photos/965989/pexels-photo-965989.jpeg?auto=compress&cs=tinysrgb&w=800',
                fit: BoxFit.cover,
              ),
            ),
            GestureDetector(
              onTap: () {
                showCustomSnackBar(
                  context: context,
                  message: Loc.tr(AppStrings.perfumeComingSoon),
                  icon: Icons.info_outline,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      Loc.tr(AppStrings.comingSoon),
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      Loc.tr(AppStrings.discountUpTo),
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    Loc.tr(AppStrings.beautyWorld),
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Loc.tr(AppStrings.perfumeDescription),
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.lock_outline,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          Loc.tr(AppStrings.comingSoon),
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(String title, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        List<Map<String, dynamic>> products = [];
        switch (title) {
          case 'الفيتامينات':
            products = [
              {
                'title': 'فيتامين د3',
                'subtitle': 'فيتامين أساسي لصحة العظام والمناعة',
                'price': '18.99',
                'image':
                    'https://images.pexels.com/photos/360622/pexels-photo-360622.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': true,
              },
              {
                'title': 'فيتامين C',
                'subtitle': 'دعم الجهاز المناعي',
                'price': '14.99',
                'image':
                    'https://images.pexels.com/photos/4386466/pexels-photo-4386466.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
              {
                'title': 'زيت السمك أوميجا 3',
                'subtitle': 'دعم صحة القلب والدماغ',
                'price': '22.99',
                'image':
                    'https://images.pexels.com/photos/360622/pexels-photo-360622.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
            ];
            break;
          case 'المضادات':
            products = [
              {
                'title': 'أموكسيسيلين',
                'subtitle': 'مضاد حيوي واسع الطيف',
                'price': '15.99',
                'image':
                    'https://images.pexels.com/photos/139398/pexels-photo-139398.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': true,
              },
              {
                'title': 'أزيثروميسين',
                'subtitle': 'مضاد حيوي فعال للعدوى البكتيرية',
                'price': '19.99',
                'image':
                    'https://images.pexels.com/photos/593451/pexels-photo-593451.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
            ];
            break;
          case 'السكري':
            products = [
              {
                'title': 'أنسولين طويل المفعول',
                'subtitle': 'أنسولين متحكم في مستويات السكر',
                'price': '45.99',
                'image':
                    'https://images.pexels.com/photos/7446697/pexels-photo-7446697.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': true,
              },
              {
                'title': 'جهاز قياس السكر',
                'subtitle': 'جهاز دقيق لقياس نسبة السكر في الدم',
                'price': '28.99',
                'image':
                    'https://images.pexels.com/photos/7446671/pexels-photo-7446671.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
            ];
            break;
          case 'القلب':
            products = [
              {
                'title': 'أسبرين حماية',
                'subtitle': 'للحفاظ على صحة القلب',
                'price': '12.50',
                'image':
                    'https://images.pexels.com/photos/143654/pexels-photo-143654.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
              {
                'title': 'جهاز ضغط الدم',
                'subtitle': 'مقياس ضغط رقمي دقيق',
                'price': '145.00',
                'image':
                    'https://images.pexels.com/photos/7653123/pexels-photo-7653123.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': true,
              },
            ];
            break;
          case 'العناية':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CategoryScreen()),
            );
            return;
          case 'أطفال':
            products = [
              {
                'title': 'حليب أطفال رقم 1',
                'subtitle': 'تركيبة مغذية للرضع',
                'price': '65.00',
                'image':
                    'https://images.pexels.com/photos/15918237/pexels-photo-15918237.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
              {
                'title': 'حفاضات عبوة كبيرة',
                'subtitle': 'راحة فائقة لطفلك',
                'price': '85.00',
                'image':
                    'https://images.pexels.com/photos/3845347/pexels-photo-3845347.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': true,
              },
            ];
            break;
          case 'المسكنات':
            products = [
              {
                'title': 'بنادول إكسترا',
                'subtitle': 'تسكين فعال وسريع للألم',
                'price': '14.50',
                'image':
                    'https://images.pexels.com/photos/3683099/pexels-photo-3683099.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
              {
                'title': 'إيبوبروفين 400',
                'subtitle': 'مسكن للألم ومضاد للالتهاب',
                'price': '11.00',
                'image':
                    'https://images.pexels.com/photos/3873143/pexels-photo-3873143.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
            ];
            break;
          case 'النظافة':
            products = [
              {
                'title': 'معقم يدين',
                'subtitle': 'يقضي على 99.9% من الجراثيم',
                'price': '10.00',
                'image':
                    'https://images.pexels.com/photos/3959485/pexels-photo-3959485.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': false,
              },
              {
                'title': 'كمامات طبية',
                'subtitle': 'عبوة 50 كمامة',
                'price': '25.00',
                'image':
                    'https://images.pexels.com/photos/3951888/pexels-photo-3951888.jpeg?auto=compress&cs=tinysrgb&w=600',
                'isOutOfStock': true,
              },
            ];
            break;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                CategoryDetailScreen(categoryName: title, products: products),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            width: 75,
            height: 75,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF004D40),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkImage(String url, {BoxFit fit = BoxFit.cover}) {
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                : null,
            color: const Color(0xFF00AD98).withOpacity(0.3),
            strokeWidth: 2,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[100],
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.grey[400],
                  size: 30,
                ),
                const SizedBox(height: 4),
                Text(
                  'قريباً',
                  style: GoogleFonts.inter(
                    color: Colors.grey[400],
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showNotificationOverlay(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Notifications',
      barrierColor: Colors.black.withOpacity(0.4),
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) {
        return StatefulBuilder(
          builder: (context, setOverlayState) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(20, 50, 20, 0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'الإشعارات',
                                    style: GoogleFonts.inter(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF004D40),
                                    ),
                                  ),
                                  if (_notifications.isNotEmpty) ...[
                                    const SizedBox(height: 12),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _notifications.clear();
                                        });
                                        setOverlayState(() {});
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.8),
                                          borderRadius: BorderRadius.circular(
                                            25,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.05,
                                              ),
                                              blurRadius: 10,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Text(
                                          'مسح الكل',
                                          style: GoogleFonts.inter(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF004D40),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Color(0xFF004D40),
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          if (_notifications.isNotEmpty) ...[
                            // Notification Items
                            ..._notifications.asMap().entries.map((entry) {
                              int index = entry.key;
                              var notification = entry.value;
                              return Column(
                                children: [
                                  _buildNotificationCard(
                                    context,
                                    notification['title'],
                                    notification['time'],
                                    notification['icon'],
                                    true,
                                    onTap: () {
                                      if (notification['isProduct'] == true) {
                                        Navigator.pop(context);
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const ProductDetailScreen(
                                                  title: 'فيتامين D3',
                                                  image:
                                                      'https://images.pexels.com/photos/4386466/pexels-photo-4386466.jpeg?auto=compress&cs=tinysrgb&w=600',
                                                  price: '18.99',
                                                ),
                                          ),
                                        );
                                      }
                                      setState(() {
                                        _notifications.removeAt(index);
                                      });
                                      setOverlayState(() {});
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              );
                            }),
                            const SizedBox(height: 8),
                          ] else
                            _buildEmptyNotifications(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -0.05),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildNotificationCard(
    BuildContext context,
    String title,
    String time,
    IconData icon,
    bool hasDot, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.85),
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            // Right Icon
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Icon(icon, color: const Color(0xFF01C9AF), size: 24),
            ),
            const SizedBox(width: 15),
            // Center Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF004D40),
                      height: 1.4,
                    ),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    time,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w500,
                    ),
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15),
            // Left Dot
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: hasDot ? const Color(0xFF01C9AF) : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyNotifications() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_none,
              size: 60,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          Text(
            'لا توجد إشعارات',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF004D40),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'ستظهر إشعاراتك هنا',
            style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
