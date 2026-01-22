import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/screens/profile/change_email_screen.dart';

class PrivacySecurityScreen extends StatelessWidget {
  const PrivacySecurityScreen({super.key});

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
                    _buildPrivacyItem(
                      title: 'تغيير البريد الإلكتروني',
                      subtitle:
                          'قم بتحديث عنوان بريدك الإلكتروني المرتبط بحسابك',
                      icon: Icons.email_outlined,
                      iconBgColor: const Color(0xFFE3F2FD),
                      isIconShow: true,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChangeEmailScreen(),
                          ),
                        );
                      },
                    ),
                    _buildPrivacyItem(
                      title: 'سياسة الخصوصية',
                      subtitle:
                          'نحن في Pharmazol نلتزم بحماية خصوصيتك وبياناتك الشخصية وفقاً لأعلى معايير الأمان.',
                      icon: Icons.shield_outlined,
                      iconBgColor: const Color(0xFFF1F8E9),
                    ),
                    _buildPrivacyItem(
                      title: 'استخدام البيانات',
                      subtitle:
                          'نستخدم بياناتك فقط لتحسين تجربتك وتقديم خدمات صيدلية موثوقة.',
                      icon: Icons.analytics_outlined,
                      iconBgColor: const Color(0xFFE0F7FA),
                    ),
                    _buildPrivacyItem(
                      title: 'حماية الحساب',
                      subtitle: 'حسابك محمي بتشفير متقدم ومصادقة آمنة.',
                      icon: Icons.lock_outline,
                      iconBgColor: const Color(0xFFE8EAF6),
                    ),
                    _buildPrivacyItem(
                      title: 'معالجة البيانات',
                      subtitle:
                          'جميع بياناتك مشفرة ومحفوظة بأمان ولا يتم مشاركتها مع جهات خارجية.',
                      icon: Icons.visibility_outlined,
                      iconBgColor: const Color(0xFFE0F2F1),
                    ),
                    _buildPrivacyItem(
                      title: 'نصائح الأمان',
                      subtitle:
                          'استخدم كلمة مرور قوية وفعل المصادقة الثنائية لحماية أفضل.',
                      icon: Icons.vpn_key_outlined,
                      iconBgColor: const Color(0xFFFFF3E0),
                    ),
                    _buildPrivacyItem(
                      title: 'خصوصية البيانات الطبية',
                      subtitle:
                          'بياناتك الصحية محمية بموجب قوانين الخصوصية الطبية ولا يمكن الوصول إليها إلا بإذنك.',
                      icon: Icons.info_outline,
                      iconBgColor: const Color(0xFFFFEBEE),
                      isLast: true,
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
          Text(
            Loc.tr(AppStrings.privacyAndSecurity),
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

  Widget _buildPrivacyItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconBgColor,
    VoidCallback? onTap,
    bool isIconShow = false,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            if (isIconShow)
              Icon(
                Icons
                    .chevron_right, // Left chevron as a forward indicator in RTL
                color: Colors.grey[400],
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
