import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  final Map<String, bool> _settings = {
    'orders': true,
    'offers': true,
    'availability': true,
    'delivery': true,
    'newProducts': false,
  };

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
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Text(
                                     Loc.tr(AppStrings.notificationPreferences),
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      _buildNotificationItem(
                        id: 'orders',
                        title: 'إشعارات الطلبات',
                        subtitle: 'تحديثات حالة الطلب والتأكيدات',
                        icon: Icons.shopping_cart_outlined,
                        iconBgColor: const Color(0xFFE0F2F1),
                      ),
                      _buildNotificationItem(
                        id: 'offers',
                        title: 'العروض والخصومات',
                        subtitle: 'أحدث العروض والكوبونات الحصرية',
                        icon: Icons.local_offer_outlined,
                        iconBgColor: const Color(0xFFE0F7FA),
                      ),
                      _buildNotificationItem(
                        id: 'availability',
                        title: 'تنبيهات التوفر',
                        subtitle: 'عندما تتوفر المنتجات المطلوبة',
                        icon: Icons.notifications_none,
                        iconBgColor: const Color(0xFFF1F8E9),
                      ),
                      _buildNotificationItem(
                        id: 'delivery',
                        title: 'تحديثات التوصيل',
                        subtitle: 'تتبع شحنتك خطوة بخطوة',
                        icon: Icons.local_shipping_outlined,
                        iconBgColor: const Color(0xFFE0F2F1),
                      ),
                      _buildNotificationItem(
                        id: 'newProducts',
                        title: 'منتجات جديدة',
                        subtitle: 'إشعارات عن المنتجات الجديدة في الصيدلية',
                        icon: Icons.inventory_2_outlined,
                        iconBgColor: const Color(0xFFE8F5E9),
                        isLast: true,
                      ),
                    ],
                  ),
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
                Icons.chevron_right, // Correct for back in RTL
                color: Color(0xFF003D34),
                size: 24,
              ),
            ),
          ),
          Text(
            Loc.tr(AppStrings.notificationSettings),
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF003D34),
            ),
          ),
          const SizedBox(width: 45), // Balance the back button
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required String id,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconBgColor,
    bool isLast = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: isLast ? 20 : 16),
      padding: const EdgeInsets.all(20),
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
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: iconBgColor.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: const Color(0xFF003D34), size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF003D34),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch(
            value: _settings[id] ?? false,
            onChanged: (value) {
              setState(() {
                _settings[id] = value;
              });
            },
            activeThumbColor: const Color(0xFF01C9AF),
            activeTrackColor: const Color(0xFF01C9AF).withOpacity(0.2),
            inactiveTrackColor: Colors.grey[200],
            inactiveThumbColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
