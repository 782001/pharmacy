import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';

class UserGuideScreen extends StatefulWidget {
  const UserGuideScreen({super.key});

  @override
  State<UserGuideScreen> createState() => _UserGuideScreenState();
}

class _UserGuideScreenState extends State<UserGuideScreen> {
  int _expandedIndex = -1;

  final List<Map<String, dynamic>> _guides = [
    {
      'title': 'البحث والتصفح',
      'subtitle':
          'ابحث عن المنتجات باستخدام شريط البحث أو تصفح الفئات المختلفة',
      'icon': Icons.search,
      'steps': [
        'اضغط على شريط البحث في الأعلى',
        'اكتب اسم المنتج أو المكون النشط',
        'أو تصفح الفئات: أدوية، تجميل، عطور',
        'استخدم الفلاتر لتحسين النتائج',
      ],
    },
    {
      'title': 'الطلب والشراء',
      'subtitle': 'كيفية إضافة المنتجات للسلة وإتمام الطلب',
      'icon': Icons.shopping_cart_outlined,
      'steps': [
        'اضغط على المنتج لعرض التفاصيل',
        'اضغط "أضف للسلة" واختر الكمية',
        'اذهب إلى السلة من الأسفل',
        'راجع طلبك واضغط "إتمام الطلب"',
      ],
    },
    {
      'title': 'الدفع',
      'subtitle': 'طرق الدفع المتاحة وكيفية استخدام الكوبونات',
      'icon': Icons.account_balance_wallet_outlined,
      'steps': [
        'اختر طريقة الدفع: نقدي أو تحويل بنكي',
        'أدخل كود الخصم إن وجد',
        'راجع الإجمالي والخصومات',
        'اضغط "تأكيد الدفع"',
      ],
    },
    {
      'title': 'التوصيل والتتبع',
      'subtitle': 'كيفية تتبع طلبك ومعرفة حالة التوصيل',
      'icon': Icons.local_shipping_outlined,
      'steps': [
        'افتح قسم "السجل" من الأسفل',
        'اضغط على الطلب لعرض التفاصيل',
        'شاهد الجدول الزمني الكامل',
        'ستصلك إشعارات عند كل تحديث',
      ],
    },
    {
      'title': 'المفضلة',
      'subtitle': 'احفظ منتجاتك المفضلة للوصول السريع',
      'icon': Icons.favorite_border,
      'steps': [
        'اضغط على أيقونة القلب في أي منتج',
        'انتقل إلى قسم "المفضلة"',
        'يمكنك إضافة المنتج للسلة من هناك',
        'إزالة المنتجات بلمسة واحدة',
      ],
    },
    {
      'title': 'الإشعارات',
      'subtitle': 'ابق على اطلاع بتحديثات الطلبات والعروض',
      'icon': Icons.notifications_none,
      'steps': [
        'فعل الإشعارات في إعدادات التطبيق',
        'تلقي تحديثات فورية لحالة الطلب',
        'احصل على عروض حصرية وتنبيهات',
        'تخصيص أنواع الإشعارات التي تهمك',
      ],
    },
    {
      'title': 'المنتجات غير المتوفرة',
      'subtitle': 'كيفية طلب شعار عند توفر المنتج',
      'icon': Icons.inventory_2_outlined,
      'steps': [
        'ابحث عن المنتج المطلوب',
        'اضغط على "أعلمني عند التوفر"',
        'ستصلك رسالة فور توفر المنتج',
        'يمكنك عرض طلبات الإخطار في ملفك',
      ],
    },
  ];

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
              _buildHeader(context),
              const SizedBox(height: 30),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    _buildSectionTitle('كيفية استخدام التطبيق'),
                    const SizedBox(height: 20),
                    ...List.generate(
                      _guides.length,
                      (index) => _buildGuideItem(index),
                    ),
                    const SizedBox(height: 100), // Bottom space
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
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
              child: const Icon(
                Icons.chevron_left,
                color: Color(0xFF003D34),
                size: 24,
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_outlined,
                  color: Color(0xFF01C9AF),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                Loc.tr(AppStrings.userGuide),

                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF003D34),
                ),
              ),
            ],
          ),
          const SizedBox(width: 45), // Balance the back button
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.grey[600],
      ),
    );
  }

  Widget _buildGuideItem(int index) {
    final bool isExpanded = _expandedIndex == index;
    final guide = _guides[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _expandedIndex = isExpanded ? -1 : index;
              });
            },
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFB),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      guide['icon'],
                      color: const Color(0xFF003D34),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          guide['title']!,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF003D34),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          guide['subtitle']!,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.chevron_left,
                    color: Colors.grey[400],
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: List.generate(
                    guide['steps'].length,
                    (idx) => _buildStepRow(idx + 1, guide['steps'][idx]),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStepRow(int number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF004D40),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              number.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: const Color(0xFF003D34),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
