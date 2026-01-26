import 'package:flutter/material.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/core/utils/styles.dart';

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
    return Scaffold(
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
                      Loc.tr(context, AppStrings.notificationPreferences),
                      style: TextStyles.styleGrey600Regular16(),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    _buildNotificationItem(
                      id: 'orders',
                      title: Loc.tr(
                        context,
                        AppStrings.orderNotificationsTitle,
                      ),
                      subtitle: Loc.tr(
                        context,
                        AppStrings.orderNotificationsSubtitle,
                      ),
                      icon: Icons.shopping_cart_outlined,
                      iconBgColor: const Color(0xFFE0F2F1),
                    ),
                    _buildNotificationItem(
                      id: 'offers',
                      title: Loc.tr(context, AppStrings.offersTitle),
                      subtitle: Loc.tr(context, AppStrings.offersSubtitle),
                      icon: Icons.local_offer_outlined,
                      iconBgColor: const Color(0xFFE0F7FA),
                    ),
                    _buildNotificationItem(
                      id: 'availability',
                      title: Loc.tr(
                        context,
                        AppStrings.availabilityAlertsTitle,
                      ),
                      subtitle: Loc.tr(
                        context,
                        AppStrings.availabilityAlertsSubtitle,
                      ),
                      icon: Icons.notifications_none,
                      iconBgColor: const Color(0xFFF1F8E9),
                    ),
                    _buildNotificationItem(
                      id: 'delivery',
                      title: Loc.tr(context, AppStrings.deliveryUpdatesTitle),
                      subtitle: Loc.tr(
                        context,
                        AppStrings.deliveryUpdatesSubtitle,
                      ),
                      icon: Icons.local_shipping_outlined,
                      iconBgColor: const Color(0xFFE0F2F1),
                    ),
                    _buildNotificationItem(
                      id: 'newProducts',
                      title: Loc.tr(context, AppStrings.newProductsTitle),
                      subtitle: Loc.tr(context, AppStrings.newProductsSubtitle),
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
                Icons.chevron_left, // Correct for back in RTL
                color: Color(0xFF003D34),
                size: 24,
              ),
            ),
          ),
          Text(
            Loc.tr(context, AppStrings.notificationSettings),
            style: TextStyles.stylePrimaryBold18(),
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
                Text(title, style: TextStyles.stylePrimaryBold15()),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyles.styleGrey600Regular12Height14(),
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
