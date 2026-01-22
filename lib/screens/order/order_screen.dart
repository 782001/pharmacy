import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/screens/order/order_details_screen.dart';
import 'package:pharmacy/screens/widgets/custom_snackbar.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _selectedFilter = 'الكل';

  final List<Map<String, dynamic>> _orders = [
    {
      'orderId': 'ORD-20251218-002',
      'date': '2025 / 12 / 16',
      'status': 'في الطريق',
      'statusColor': const Color(0xFF2196F3),
      'statusIcon': Icons.local_shipping_outlined,
      'items': [
        {
          'name': 'شامبو صحي',
          'quantity': 2,
          'image':
              'https://images.pexels.com/photos/3993212/pexels-photo-3993212.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
        {
          'name': 'لبن عضوي',
          'quantity': 1,
          'image':
              'https://images.pexels.com/photos/3762879/pexels-photo-3762879.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
      ],
      'total': '89.50',
    },
    {
      'orderId': 'ORD-20251218-001',
      'date': '2025 / 12 / 15',
      'status': 'تم التوصيل',
      'statusColor': const Color(0xFF4CAF50),
      'statusIcon': Icons.check_circle_outline,
      'items': [
        {
          'name': 'أقراص تسكين الألم',
          'quantity': 2,
          'image':
              'https://images.pexels.com/photos/3683098/pexels-photo-3683098.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
        {
          'name': 'فيتامين 3',
          'quantity': 1,
          'image':
              'https://images.pexels.com/photos/4386466/pexels-photo-4386466.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
      ],
      'total': '45.97',
    },
    {
      'orderId': 'ORD-20251218-003',
      'date': '2025 / 12 / 14',
      'status': 'ملغي',
      'statusColor': const Color(0xFFFF5252),
      'statusIcon': Icons.cancel_outlined,
      'items': [
        {
          'name': 'كريم مرطب',
          'quantity': 1,
          'image':
              'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
      ],
      'total': '24.99',
    },
    {
      'orderId': 'ORD-20251218-004',
      'date': '2025 / 12 / 10',
      'status': 'تم التوصيل',
      'statusColor': const Color(0xFF4CAF50),
      'statusIcon': Icons.check_circle_outline,
      'items': [
        {
          'name': 'منظف اليدين',
          'quantity': 3,
          'image':
              'https://images.pexels.com/photos/3959485/pexels-photo-3959485.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
        {
          'name': 'كمامات طبية',
          'quantity': 2,
          'image':
              'https://images.pexels.com/photos/3951888/pexels-photo-3951888.jpeg?auto=compress&cs=tinysrgb&w=600',
        },
      ],
      'total': '67.80',
    },
  ];

  List<Map<String, dynamic>> get _filteredOrders {
    if (_selectedFilter == 'الكل') {
      return _orders;
    } else {
      return _orders
          .where((order) => order['status'] == _selectedFilter)
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildHeader(),
            const SizedBox(height: 30),
            _buildFilterTabs(),
            const SizedBox(height: 20),
            Expanded(
              child: _filteredOrders.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.only(
                        left: 24,
                        right: 24,
                        bottom: 120,
                      ),
                      itemCount: _filteredOrders.length,
                      itemBuilder: (context, index) {
                        return _buildOrderCard(_filteredOrders[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            Loc.tr(AppStrings.ordersHistory),
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF004D40),
            ),
          ),
          // Container(
          //   width: 45,
          //   height: 45,
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     shape: BoxShape.circle,
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withOpacity(0.05),
          //         blurRadius: 10,
          //       ),
          //     ],
          //   ),
          //   child: const Icon(
          //     Icons.arrow_forward,
          //     color: Color(0xFF004D40),
          //     size: 24,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    final filters = ['الكل', 'مسلمة', 'في الطريق', 'ملغاة'];
    final filterMappings = {
      'الكل': 'الكل',
      'مسلمة': 'تم التوصيل',
      'في الطريق': 'في الطريق',
      'ملغاة': 'ملغي',
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: filters
              .map((filter) {
                final isActive = _selectedFilter == filterMappings[filter];
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedFilter = filterMappings[filter]!;
                      });
                    },
                    child: Container(
                      height: double.infinity,
                      decoration: BoxDecoration(
                        gradient: isActive
                            ? const LinearGradient(
                                colors: [Color(0xFF00897B), Color(0xFF00AD98)],
                                begin: Alignment.bottomRight,
                                end: Alignment.topLeft,
                              )
                            : null,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        filter,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: isActive
                              ? FontWeight.bold
                              : FontWeight.w600,
                          color: isActive
                              ? Colors.white
                              : const Color(0xFF004D40),
                        ),
                      ),
                    ),
                  ),
                );
              })
              .toList()
              .reversed
              .toList(), // Reversed for RTL layout in a Row
        ),
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 18,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 8),
                  Text(
                    order['orderId'],
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF004D40),
                    ),
                  ),
                ],
              ),
              // Status Badge on RIGHT
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: order['statusColor'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text(
                      order['status'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: order['statusColor'],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      order['statusIcon'],
                      size: 16,
                      color: order['statusColor'],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            order['date'],
            style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[400]),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),
          ...List.generate(order['items'].length, (index) {
            final item = order['items'][index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      item['image'],
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(Icons.image, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Text Details on RIGHT
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item['name'],
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF004D40),
                        ),
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${Loc.tr(AppStrings.quantity)} ${item['quantity']}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          // Divider
          Container(height: 1, color: Colors.grey[200]),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Row(
                  children: [
                    Flexible(
                      child: GestureDetector(
                        onTap: () => _showReorderSnackbar(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: const Color(0xFF00AD98),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.refresh,
                                size: 14,
                                color: Color(0xFF00AD98),
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  Loc.tr(AppStrings.reorder),
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF00AD98),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // View Details - Filled Green
                    Flexible(
                      child: GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => DraggableScrollableSheet(
                              initialChildSize: 0.9,
                              minChildSize: 0.5,
                              maxChildSize: 0.95,
                              builder: (context, scrollController) =>
                                  OrderDetailScreen(order: order),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF00AD98), Color(0xFF00897B)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.visibility_outlined,
                                size: 14,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  Loc.tr(AppStrings.viewDetails),
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Total Price on RIGHT
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    Loc.tr(AppStrings.total),
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        Loc.tr(AppStrings.currencySar),
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF00AD98),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        order['total'],
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF00AD98),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showReorderSnackbar(BuildContext context) {
    showCustomSnackBar(
      context: context,
      message: Loc.tr(AppStrings.addedToCart),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9C27B0), Color(0xFF7B1FA2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(35),
            ),
            child: const Icon(Icons.access_time, color: Colors.white, size: 60),
          ),
          const SizedBox(height: 30),
          Text(
            Loc.tr(AppStrings.noOrders),
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF004D40),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            Loc.tr(AppStrings.ordersHint),
            style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
