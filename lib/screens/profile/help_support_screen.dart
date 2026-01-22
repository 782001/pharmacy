import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  int _expandedIndex = -1;

  final List<Map<String, String>> _faqs = [
    {
      'question': 'كيف يمكنني تتبع طلبي؟',
      'answer':
          'يمكنك تتبع طلبك من خلال قسم "سجل الطلبات" في التطبيق. ستجد جميع تفاصيل الطلب وحالة التوصيل مع الجدول الزمني الكامل.',
    },
    {
      'question': 'ما هي طرق الدفع المتاحة؟',
      'answer':
          'نوفر طريقتين للدفع: الدفع نقداً عند الاستلام والتمويل البنكي. يمكنك اختيار الطريقة المناسبة عند إتمام الطلب.',
    },
    {
      'question': 'كم تستغرق مدة التوصيل؟',
      'answer':
          'نوصيل خلال 24-48 ساعة في المدن الرئيسية و 3-5 أيام عمل للمناطق الأخرى. ستتلقى إشعارات بتحديثات التوصيل.',
    },
    {
      'question': 'هل يمكنني إلغاء أو تعديل طلبي؟',
      'answer':
          'يمكنك إلغاء الطلب من خلال التطبيق طالما لم يتم شحنه بعد. للتعديل، يرجى التواصل مع فريق الدعم عبر الواتساب.',
    },
    {
      'question': 'كيف أستخدم كود الخصم؟',
      'answer':
          'أدخل كود الخصم في مربع "كود ترويجي" في صفحة سلة المشتريات قبل إتمام الطلب وسيتم تطبيق الخصم تلقائياً.',
    },
    {
      'question': 'ماذا لو كان المنتج غير متوفر؟',
      'answer':
          'في حال عدم توفر المنتج، سنقوم بإخطارك فوراً ويمكنك اختيار منتج بديل أو استرداد المبلغ المدفوع.',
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
                    _buildSectionTitle('تواصل معنا'),
                    const SizedBox(height: 20),
                    _buildContactCard(),
                    const SizedBox(height: 30),
                    _buildSectionTitle('الأسئلة الشائعة'),
                    const SizedBox(height: 20),
                    ...List.generate(
                      _faqs.length,
                      (index) => _buildFaqItem(index),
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
              child: const Icon(Icons.chevron_left, size: 24),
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
                  Icons.help_outline,
                  color: Color(0xFF01C9AF),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                Loc.tr(AppStrings.helpAndSupport),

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

  Widget _buildContactCard() {
    return Container(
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
          _buildContactItem(
            title: 'واتساب',
            value: '+966 50 123 4567',
            icon: Icons.chat_bubble_outline,
            iconColor: const Color(0xFF01C9AF),
            iconBgColor: const Color(0xFFE8F5E9),
            onTap: () {},
          ),
          Divider(height: 1, color: Colors.grey[100]),
          _buildContactItem(
            title: Loc.tr(AppStrings.email),

            value: 'support@pharmazol.com',
            icon: Icons.email_outlined,
            iconColor: const Color(0xFF01C9AF),
            iconBgColor: const Color(0xFFE0F2F1),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: iconColor, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF003D34),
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

  Widget _buildFaqItem(int index) {
    final bool isExpanded = _expandedIndex == index;
    final faq = _faqs[index];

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
                    child: const Icon(
                      Icons.help_outline,
                      color: Color(0xFF003D34),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    faq['question']!,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF003D34),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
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
                child: Text(
                  faq['answer']!,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.grey[600],
                    height: 1.6,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
