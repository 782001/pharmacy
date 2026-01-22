import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/providers/cart_provider.dart';
import 'package:pharmacy/providers/favorites_provider.dart';
import 'package:pharmacy/screens/widgets/custom_snackbar.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final String title;
  final String image;
  final String price;
  final String oldPrice;
  final String rating;
  final String reviews;

  const ProductDetailScreen({
    super.key,
    required this.title,
    required this.image,
    required this.price,
    this.oldPrice = '',
    this.rating = '0.0',
    this.reviews = '0',
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;
  late double _currentPrice;
  late String _currentTitle;
  late String _currentImage;
  final bool _isAvailable = true;

  @override
  void initState() {
    super.initState();
    _currentPrice = double.tryParse(widget.price) ?? 0.0;
    _currentTitle = widget.title;
    _currentImage = widget.image;
  }

  void _selectProduct(String title, String image, double price) {
    setState(() {
      _currentTitle = title;
      _currentImage = image;
      _currentPrice = price;
      _quantity = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF1F4),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    _buildTopActions(context),
                    const SizedBox(height: 20),
                    _buildProductImage(),
                    const SizedBox(height: 30),
                    _buildProductInfo(),
                    const SizedBox(height: 24),
                    _buildDescription(),
                    const SizedBox(height: 30),
                    if (_isAvailable) ...[
                      _buildQuantitySelector(),
                    ] else ...[
                      _buildUnavailableBanner(),
                    ],
                    const SizedBox(height: 30),
                    _buildReviewsSection(),
                    const SizedBox(height: 30),
                    _buildRelatedProducts(),
                    const SizedBox(height: 130), // Space for floating button
                  ],
                ),
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, color: Color(0xFF003D34)),
          ),
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.share_outlined, color: Color(0xFF003D34)),
            ),
            const SizedBox(width: 12),
            Consumer<FavoritesProvider>(
              builder: (context, favoritesProvider, child) {
                final product = {
                  'title': _currentTitle,
                  'image': _currentImage,
                  'price': _currentPrice.toString(),
                  'rating': widget.rating,
                  'reviews': widget.reviews,
                };
                final isFav = favoritesProvider.isFavorite(_currentTitle);
                return GestureDetector(
                  onTap: () {
                    favoritesProvider.toggleFavorite(product);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isFav ? const Color(0xFFFFECEC) : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : const Color(0xFF003D34),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: 380,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(_currentImage, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }

  Widget _buildProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _currentTitle,
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF003D34),
          ),
          textAlign: TextAlign.right,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              _currentPrice.toStringAsFixed(2),
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF00AD98),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              Loc.tr(AppStrings.currencySar),
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF00AD98),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              Loc.tr(AppStrings.reviewsCount),
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF003D34),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.star, color: Color(0xFF00AD98), size: 20),
            const Icon(Icons.star, color: Color(0xFF00AD98), size: 20),
            const Icon(Icons.star, color: Color(0xFF00AD98), size: 20),
            const Icon(Icons.star, color: Color(0xFF00AD98), size: 20),
            const Icon(Icons.star_border, color: Colors.grey, size: 20),
          ],
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        children: [
          Text(
            'Experience deeply nourished and radiant skin with our luxurious moisturizing cream. Enriched with natural botanical extracts and hyaluronic acid, this cream provides intense hydration while improving skin texture and tone.',
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.grey[800],
              height: 1.8,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildUnavailableBanner() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFf6cfd3),
        borderRadius: BorderRadius.circular(45),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0XFFf8a1a5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_none_outlined,
              color: Color(0xFFD32F2F),
              size: 28,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Loc.tr(AppStrings.productUnavailable),
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFD32F2F),
                  ),
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 4),
                Text(
                  Loc.tr(AppStrings.requestAvailability),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: const Color(0xFFD32F2F).withOpacity(0.7),
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(45),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // RTL Start = Right
        children: [
          Text(
            Loc.tr(AppStrings.quantity),
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF003D34),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Price Info (Right in RTL - First Child)
              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // RTL Start = Right
                children: [
                  Text(
                    Loc.tr(AppStrings.total),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        (_currentPrice * _quantity).toStringAsFixed(2),
                        style: GoogleFonts.inter(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF003D34),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        Loc.tr(AppStrings.currencySar),
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF003D34),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Quantity Controls (Left in RTL - Second Child)
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFB),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 0,
                  vertical: 6,
                ), // Compact container
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildQtyBtn(Icons.add, () {
                      setState(() => _quantity++);
                    }, isAdd: true),
                    const SizedBox(width: 16),
                    Text(
                      '$_quantity',
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF003D34),
                      ),
                    ),
                    const SizedBox(width: 16),
                    _buildQtyBtn(Icons.remove, () {
                      if (_quantity > 1) setState(() => _quantity--);
                    }),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap, {bool isAdd = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          color: isAdd
              ? const Color(0xFF004D40)
              : Colors.white, // Darker teal for add
          borderRadius: BorderRadius.circular(18), // Squircle shape
          boxShadow: isAdd
              ? [
                  BoxShadow(
                    color: const Color(0xFF004D40).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
          border: isAdd
              ? null
              : Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Icon(
          icon,
          color: isAdd ? Colors.white : const Color(0xFF004D40),
          size: 28,
        ),
      ),
    );
  }

  Widget _buildReviewsSection() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F9FB),
        borderRadius: BorderRadius.circular(45),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 5),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Loc.tr(AppStrings.reviews),
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF003D34),
            ),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(45),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    Loc.tr(AppStrings.ratingInfo),
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
                const SizedBox(width: 25),
                Column(
                  children: [
                    Text(
                      '4.7',
                      style: GoogleFonts.inter(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF003D34),
                      ),
                    ),
                    Row(
                      children: [
                        ...List.generate(5, (index) {
                          return Icon(
                            index == 4 ? Icons.star_border : Icons.star,
                            color: const Color(0xFF01C9AF),
                            size: 18,
                          );
                        }),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      Loc.tr(AppStrings.reviewsCount),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildReviewCard(
            'أحمد محمد',
            '2024 / 12 / 15',
            'منتج ممتاز وجودة عالية، أنصح به بشدة!',
          ),
          const SizedBox(height: 16),
          _buildReviewCard(
            'فاطمة علي',
            '2024 / 12 / 10',
            'جيد جداً ولكن السعر مرتفع قليلاً',
            rating: 4,
          ),
          const SizedBox(height: 16),
          _buildReviewCard(
            'محمود خالد',
            '2024 / 12 / 05',
            'استخدمته لأول مرة والنتيجة رائعة، شكراً Pharmazol',
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
              color: const Color(0xFF01C9AF).withOpacity(0.08),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                Loc.tr(AppStrings.rateAfterPurchase),
                style: GoogleFonts.inter(
                  color: const Color(0xFF003D34),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(
    String name,
    String date,
    String comment, {
    int rating = 5,
  }) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                date,
                style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[400]),
              ),
              Row(
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF003D34),
                    ),
                  ),
                  const SizedBox(width: 15),
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.grey[100],
                    child: Icon(
                      Icons.person,
                      color: Colors.grey[400],
                      size: 32,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: List.generate(5, (index) {
              return Icon(
                index < rating ? Icons.star : Icons.star_border,
                color: const Color(0xFF01C9AF),
                size: 20,
              );
            }),
          ),
          const SizedBox(height: 16),
          Text(
            comment,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.grey[600],
              height: 1.7,
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedProducts() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              Loc.tr(AppStrings.viewAll),
              style: GoogleFonts.inter(
                fontSize: 15,
                color: const Color(0xFF01C9AF),
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              Loc.tr(AppStrings.youMayLike),
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003D34),
              ),
              textAlign: TextAlign.right,
            ),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 300,
          child: ListView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            reverse: true,
            children: [
              _buildSmallProductCard(
                'كريم مرطب',
                '24.99',
                '4.7',
                'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=600',
                _currentTitle == 'كريم مرطب',
                () => _selectProduct(
                  'كريم مرطب',
                  'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=600',
                  24.99,
                ),
              ),
              _buildSmallProductCard(
                'سيروم مضاد للشيخوخة',
                '32.99',
                '4.9',
                'https://images.pexels.com/photos/3762871/pexels-photo-3762871.jpeg?auto=compress&cs=tinysrgb&w=600',
                _currentTitle == 'سيروم مضاد للشيخوخة',
                () => _selectProduct(
                  'سيروم مضاد للشيخوخة',
                  'https://images.pexels.com/photos/3762871/pexels-photo-3762871.jpeg?auto=compress&cs=tinysrgb&w=600',
                  32.99,
                ),
              ),
              _buildSmallProductCard(
                'منظف البشرة',
                '19.50',
                '4.6',
                'https://images.pexels.com/photos/3762466/pexels-photo-3762466.jpeg?auto=compress&cs=tinysrgb&w=600',
                _currentTitle == 'منظف البشرة',
                () => _selectProduct(
                  'منظف البشرة',
                  'https://images.pexels.com/photos/3762466/pexels-photo-3762466.jpeg?auto=compress&cs=tinysrgb&w=600',
                  19.50,
                ),
              ),
              _buildSmallProductCard(
                'زيت الوجه الطبيعي',
                '45.00',
                '4.8',
                'https://images.pexels.com/photos/3762481/pexels-photo-3762481.jpeg?auto=compress&cs=tinysrgb&w=600',
                _currentTitle == 'زيت الوجه الطبيعي',
                () => _selectProduct(
                  'زيت الوجه الطبيعي',
                  'https://images.pexels.com/photos/3762481/pexels-photo-3762481.jpeg?auto=compress&cs=tinysrgb&w=600',
                  45.00,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSmallProductCard(
    String title,
    String price,
    String rating,
    String img,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(left: 10),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: isSelected ? const Color(0xFF01C9AF) : Colors.transparent,
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Container(
                color: const Color(0xFFF8FAFB),
                child: Image.network(
                  img,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF003D34),
              ),
              textAlign: TextAlign.right,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      price,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF01C9AF),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      Loc.tr(AppStrings.currencySar),
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: const Color(0xFF01C9AF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      rating,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.star, color: Color(0xFF01C9AF), size: 18),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    final bool isAvailable = _isAvailable;
    return Positioned(
      bottom: 25,
      left: 24,
      right: 24,
      child: Container(
        height: 85,
        decoration: BoxDecoration(
          color: const Color(0xFF003D34),
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF003D34).withOpacity(0.4),
              blurRadius: 25,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isAvailable) ...[
              const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 26,
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  context.read<CartProvider>().addItem(
                    productId: _currentTitle,
                    title: _currentTitle,
                    image: _currentImage,
                    price: _currentPrice,
                  );
                  showCustomSnackBar(
                    context: context,
                    message: Loc.tr(AppStrings.addedToCart),
                  );
                },
                child: Text(
                  Loc.tr(AppStrings.addToCart),
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ] else ...[
              Text(
                Loc.tr(AppStrings.notifyWhenAvailable),
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.notifications_none_outlined,
                color: Colors.white,
                size: 25,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
