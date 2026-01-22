import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/providers/cart_provider.dart';
import 'package:pharmacy/providers/favorites_provider.dart';
import 'package:pharmacy/screens/widgets/custom_snackbar.dart';
import 'package:provider/provider.dart';

class CategoryDetailScreen extends StatelessWidget {
  final String categoryName;
  final List<Map<String, dynamic>> products;

  const CategoryDetailScreen({
    super.key,
    required this.categoryName,
    this.products = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFB),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // ================= HEADER =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: _circleButton(
                        const Icon(Icons.arrow_back, color: Color(0xFF003D34)),
                      ),
                    ),

                    Column(
                      children: [
                        Text(
                          categoryName,
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF003D34),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${products.length} ${Loc.tr(AppStrings.product)}',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey[500],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 45),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ================= SEARCH =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: '...ابحث عن الأدوية',
                      hintStyle: GoogleFonts.inter(
                        color: Colors.grey[400],
                        fontSize: 13,
                      ),
                      suffixIcon: const Icon(Icons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ================= CONTENT =================
              Expanded(
                child: products.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return _buildProductItem(context, products[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= CONTENT =================
  Widget _buildProductItem(BuildContext context, Map<String, dynamic> product) {
    return ProductItemCard(product: product);
  }

  // ================= EMPTY STATE =================
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                ),
              ],
            ),
            child: const Icon(Icons.search, size: 50, color: Colors.grey),
          ),
          const SizedBox(height: 30),
          Text(
            Loc.tr(AppStrings.noResults),
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF003D34),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            Loc.tr(AppStrings.tryDifferentSearch),
            style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _circleButton(Widget child) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Center(child: child),
    );
  }
}

class ProductItemCard extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductItemCard({super.key, required this.product});

  @override
  State<ProductItemCard> createState() => _ProductItemCardState();
}

class _ProductItemCardState extends State<ProductItemCard> {
  bool isNotified = false;

  @override
  Widget build(BuildContext context) {
    bool isOutOfStock = widget.product['isOutOfStock'] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // ================= IMAGE =================
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: SizedBox(
                      width: 120,
                      height: 120,
                      child:
                          (widget.product['image'] is String &&
                              (widget.product['image'] as String).isNotEmpty)
                          ? Image.network(
                              widget.product['image'],
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _imagePlaceholder(),
                            )
                          : _imagePlaceholder(),
                    ),
                  ),
                  if (isOutOfStock)
                    Positioned(
                      top: 40,
                      left: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF4D4D),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          Loc.tr(AppStrings.outOfStock),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 20),

              // ================= INFO =================
              Expanded(
                child: SizedBox(
                  height: 120,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.product['title'] ??   Loc.tr(AppStrings.product),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF003D34),
                              ),
                            ),
                          ),
                          Consumer<FavoritesProvider>(
                            builder: (context, favoritesProvider, child) {
                              final isFav = favoritesProvider.isFavorite(
                                widget.product['title'] ?? '',
                              );
                              return GestureDetector(
                                onTap: () {
                                  favoritesProvider.toggleFavorite(
                                    widget.product,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: isFav
                                        ? const Color(0xFFFFECEC)
                                        : Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    size: 18,
                                    color: isFav
                                        ? Colors.red
                                        : Colors.grey[400],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.product['subtitle'] ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Colors.grey[500],
                        ),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '\$${widget.product['price']?.toString() ?? '0.00'}',
                            style: GoogleFonts.inter(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF01C9AF),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // ================= ACTIONS =================
          isOutOfStock
              ? Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                            ),
                          ],
                          borderRadius: BorderRadius.circular(30),
                          //   border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              color: Colors.grey[300],
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              Loc.tr(AppStrings.addToCart),
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[300],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Notify Me Button (Active)
                    const SizedBox(width: 12),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isNotified = !isNotified;
                          });
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            // Toggle color between muted teal-grey and light green
                            color: isNotified
                                ? const Color(0xFFE3F6EE) // Light green
                                : const Color(0xFFABCBCB), // Muted teal-grey
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Toggle Icon: Bell or Checked Bell ? Screenshot shows Bell + Checkmark
                              Icon(
                                Icons.notifications_none_outlined,
                                color: isNotified
                                    ? const Color(0xFF4CAF50)
                                    : const Color(0xFF003D34),
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                isNotified ? Loc.tr(AppStrings.registered) : Loc.tr(AppStrings.notifyWhenAvailable),
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isNotified
                                      ? const Color(0xFF4CAF50)
                                      : const Color(0xFF003D34),
                                ),
                              ),
                              if (isNotified) ...[
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.check,
                                  color: Color(0xFF4CAF50),
                                  size: 18,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : GestureDetector(
                  onTap: () {
                    context.read<CartProvider>().addItem(
                      productId: widget.product['title'] ?? '',
                      title: widget.product['title'] ?? '',
                      image: widget.product['image'] ?? '',
                      price: double.parse(
                        widget.product['price']?.toString() ?? '0',
                      ),
                    );
                    showCustomSnackBar(
                      context: context,
                      message: '${Loc.tr(AppStrings.addedToCart)} ${widget.product['title']}',
                    );
                  },
                  child: Container(
                    height: 55,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF00AD98), Color(0xFF00897B)],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00AD98).withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          Loc.tr(AppStrings.addToCart),
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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

  // ================= IMAGE PLACEHOLDER =================
  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFFE0E0E0), // Darker placeholder grey
      child: Center(
        child: Icon(
          Icons.image_outlined, // Mountain-like icon
          size: 40,
          color: Colors.grey[400],
        ),
      ),
    );
  }
}
