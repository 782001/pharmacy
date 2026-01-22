import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/providers/cart_provider.dart';
import 'package:pharmacy/providers/favorites_provider.dart';
import 'package:pharmacy/screens/widgets/custom_snackbar.dart';
import 'package:provider/provider.dart';

import '../produ_detail/product_detail_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String _selectedCategory = 'الكل';

  final List<Map<String, String>> _allProducts = [
    {
      'title': 'ذا أورديناري نياسيناميد %10 + زنك %1',
      'price': '65.00',
      'oldPrice': '85.00',
      'rating': '4.9',
      'reviews': '2567',
      'image':
          'https://images.pexels.com/photos/4465121/pexels-photo-4465121.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '24%',
      'category': 'العناية بالبشرة',
    },
    {
      'title': 'كريم سيرافي المرطب للوجه والجسم',
      'price': '89.00',
      'oldPrice': '115.00',
      'rating': '4.8',
      'reviews': '1842',
      'image':
          'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '23%',
      'category': 'العناية بالبشرة',
    },
    {
      'title': 'شامبو لوريال إلفيف للشعر التالف',
      'price': '35.00',
      'oldPrice': '45.00',
      'rating': '4.6',
      'reviews': '3421',
      'image':
          'https://images.pexels.com/photos/3993444/pexels-photo-3993444.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '22%',
      'category': 'العناية بالشعر',
    },
    {
      'title': 'نيوتروجينا هيدرو بوست جل مائي مرطب',
      'price': '95.00',
      'oldPrice': '125.00',
      'rating': '4.7',
      'reviews': '1289',
      'image':
          'https://images.pexels.com/photos/4041392/pexels-photo-4041392.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '24%',
      'category': 'العناية بالبشرة',
    },
    {
      'title': 'لاروش بوزيه واقي شمس أنثيليوس +SPF50',
      'price': '145.00',
      'oldPrice': '180.00',
      'rating': '4.9',
      'reviews': '1523',
      'image':
          'https://images.pexels.com/photos/13653100/pexels-photo-13653100.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '19%',
      'category': 'العناية بالبشرة',
    },
    {
      'title': 'زيت الأرغان المغربي للشعر',
      'price': '75.00',
      'oldPrice': '95.00',
      'rating': '4.8',
      'reviews': '982',
      'image':
          'https://images.pexels.com/photos/3735657/pexels-photo-3735657.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '21%',
      'category': 'العناية بالشعر',
    },
    {
      'title': 'فيشي مينيرال 89 سيروم حمض الهيالورونيك',
      'price': '155.00',
      'oldPrice': '195.00',
      'rating': '4.9',
      'reviews': '1634',
      'image':
          'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '21%',
      'category': 'العناية بالبشرة',
    },
    {
      'title': 'يوسيرين كريم الإصلاح المتقدم',
      'price': '105.00',
      'oldPrice': '135.00',
      'rating': '4.8',
      'reviews': '892',
      'image':
          'https://images.pexels.com/photos/6724357/pexels-photo-6724357.jpeg?auto=compress&cs=tinysrgb&w=600',
      'discount': '22%',
      'category': 'العناية بالبشرة',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFB),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: Container(
            padding: const EdgeInsets.only(
              top: 40,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      size: 18,
                      color: Color(0xFF003D34),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                Text(
                  Loc.tr(AppStrings.beautyAndCare),
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF003D34),
                  ),
                ),
                const SizedBox(width: 40), // Balance right side
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Flash Sale Banner
              _buildFlashSaleBanner(),
              const SizedBox(height: 25),
              // Categories Horizontal List
              _buildCategoriesList(),
              const SizedBox(height: 25),
              // Timer/Offer Section
              _buildTimerSection(),
              const SizedBox(height: 25),
              // Product Grid
              _buildProductGrid(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFlashSaleBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.pexels.com/photos/3762466/pexels-photo-3762466.jpeg?auto=compress&cs=tinysrgb&w=600',
          ), // Premium spa image
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              const Color(0xFF00897B).withOpacity(0.9), // Teal gradient
              const Color(0xFF004D40).withOpacity(0.4),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white.withOpacity(0.5)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        Loc.tr(AppStrings.specialOffer),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.flash_on, color: Colors.white, size: 14),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF0055),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    Loc.tr(AppStrings.discountUpTo),
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              Loc.tr(AppStrings.beautyWorld),
              style: GoogleFonts.arefRuqaa(
                fontSize: 28, // Update to Aref Ruqaa
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              Loc.tr(AppStrings.beautyDescription),
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.white.withOpacity(0.9),
                height: 1.5,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    Loc.tr(AppStrings.exploreNow),
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF003D34),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_back, // Arabic arrow direction
                    size: 14,
                    color: Color(0xFF003D34),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesList() {
    final categories = [
      {
        'title': 'الكل',
        'image':
            'https://images.pexels.com/photos/286951/pexels-photo-286951.jpeg?auto=compress&cs=tinysrgb&w=600',
      },
      {
        'title': 'العناية بالبشرة',
        'image':
            'https://images.pexels.com/photos/5069432/pexels-photo-5069432.jpeg?auto=compress&cs=tinysrgb&w=600',
      },
      {
        'title': 'العناية بالشعر',
        'image':
            'https://images.pexels.com/photos/3993444/pexels-photo-3993444.jpeg?auto=compress&cs=tinysrgb&w=600',
      },
    ];

    return SizedBox(
      height: 140, // Height for the larger cards
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 15),
        itemBuilder: (context, index) {
          final isSelected = _selectedCategory == categories[index]['title'];

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = categories[index]['title']!;
              });
            },
            child: Container(
              width: 110, // Square-ish shape
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: isSelected
                    ? Border.all(color: const Color(0xFF009688), width: 3)
                    : null,
                image: DecorationImage(
                  image: NetworkImage(categories[index]['image']!),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Gradient Overlay for Text Visibility
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        22,
                      ), // Matching border radius minus border width roughly
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),
                  // Text positioned at the bottom center
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Text(
                        categories[index]['title']!,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.arefRuqaa(
                          // Calligraphic style
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  FontWeight sizeFontWeight(bool isSelected) =>
      isSelected ? FontWeight.bold : FontWeight.w500;

  Widget _buildTimerSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                Loc.tr(AppStrings.offerEndsIn),
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF003D34),
                ),
              ),
              const SizedBox(width: 10),
              const Icon(
                Icons.access_time_filled, // Filled icon
                color: Color(0xFF009688),
                size: 22,
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _timerBox('23', 'ساعة'),
              _colon(),
              _timerBox('59', 'دقيقة'),
              _colon(),
              _timerBox('58', 'ثانية'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timerBox(String time, String label) {
    return Column(
      children: [
        Container(
          width: 40,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white, // White background
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              time,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003D34),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey[500],
          ),
        ),
      ],
    );
  }

  Widget _colon() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Text(
        ':',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF009688),
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    final displayProducts = _selectedCategory == 'الكل'
        ? _allProducts
        : _allProducts
              .where((p) => p['category'] == _selectedCategory)
              .toList();

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.50, // Reduced aspect ratio to fix overflow
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: displayProducts.length,
      itemBuilder: (context, index) {
        final product = displayProducts[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailScreen(
                  title: product['title']!,
                  image: product['image']!,
                  price: product['price']!,
                  oldPrice: product['oldPrice']!,
                  rating: product['rating']!,
                  reviews: product['reviews']!,
                ),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Section
                Expanded(
                  flex: 6, // Slightly more text space
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                        child: Image.network(
                          product['image']!,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Discount
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF003D34),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '-${product['discount']}',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      // Fav Button
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Consumer<FavoritesProvider>(
                          builder: (context, favoritesProvider, child) {
                            final isFav = favoritesProvider.isFavorite(
                              product['title']!,
                            );
                            return GestureDetector(
                              onTap: () {
                                favoritesProvider.toggleFavorite(product);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: isFav
                                      ? const Color(0xFFFFECEC)
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 16,
                                  color: isFav ? Colors.red : Colors.grey[400],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      // Add Button - MATCH COLOR
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () {
                            context.read<CartProvider>().addItem(
                              productId: product['title']!,
                              title: product['title']!,
                              image: product['image']!,
                              price: double.parse(
                                product['price']!.replaceAll(',', ''),
                              ),
                            );
                            showCustomSnackBar(
                              context: context,
                              message:
                                  'تمت إضافة ${product['title']} إلى السلة',
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Color(0xFF00AD98),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Info Section
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product['title']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.right,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF003D34),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: Color(0xFF009688),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              product['rating']!,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF003D34),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '(${product['reviews']})',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${product['oldPrice']} ${Loc.tr(AppStrings.currencySar)}',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey[400],
                                  ),
                                ),
                                Text(
                                  '${product['price']} ${Loc.tr(AppStrings.currencySar)}',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(
                                      0xFF009688,
                                    ), // Updated Teal
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
