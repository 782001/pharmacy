import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  String? _selectedState;
  String? _selectedCity;
  String? _selectedRegion;
  final TextEditingController _phoneController = TextEditingController();
  bool _showErrorNotification = false;

  final List<String> _states = [
    'الخرطوم',
    'أم درمان',
    'بحري',
    'الجزيرة',
    'النيل الأبيض',
  ];

  final Map<String, List<String>> _cityMap = {
    'الخرطوم': ['الخرطوم شرق', 'الخرطوم وسط', 'الخرطوم جنوب', 'الخرطوم شمال'],
    'أم درمان': ['أم درمان شرق', 'أم درمان غرب'],
    'بحري': ['بحري شمال', 'بحري جنوب'],
    'النيل الأبيض': ['كوستي', 'ربك', 'الدويم'],
  };

  final Map<String, List<String>> _regionMap = {
    'الخرطوم وسط': ['وسط البلد', 'الشعبي', 'السوق العربي'],
    'كوستي': ['حي النصر', 'حي الزهور'],
    'ربك': ['مربع 1', 'مربع 2'],
  };

  void _showLocationFlow() {
    _showPicker(
      title: 'اختر الولاية',
      items: _states,
      onSelected: (state) {
        setState(() {
          _selectedState = state;
          _selectedCity = null;
          _selectedRegion = null;
        });

        final cities = _cityMap[state] ?? ['مدينة 1', 'مدينة 2'];

        _showPicker(
          title: 'اختر المدينة',
          items: cities,
          onSelected: (city) {
            setState(() {
              _selectedCity = city;
              _selectedRegion = null;
            });

            final regions = _regionMap[city] ?? ['منطقة 1', 'منطقة 2'];

            _showPicker(
              title: 'اختر المنطقة',
              items: regions,
              onSelected: (region) {
                setState(() => _selectedRegion = region);
              },
            );
          },
        );
      },
    );
  }

  void _showPicker({
    required String title,
    required List<String> items,
    required Function(String) onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40),
              topRight: Radius.circular(40),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 30),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF003D34),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 40),
                  itemCount: items.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        onSelected(item);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            item,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF003D34),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    // Section 1: Automatic Selection
                    _buildSectionHeader(Loc.tr(AppStrings.autoSelection)),
                    const SizedBox(height: 12),
                    _buildAutoSelectionCard(),

                    const SizedBox(height: 30),
                    // Separator
                    _buildSeparator(),
                    const SizedBox(height: 30),

                    // Section 2: Manual Input
                    _buildSectionHeader(Loc.tr(AppStrings.manualInput)),
                    const SizedBox(height: 12),
                    _buildManualInputCard(),

                    const SizedBox(height: 30),
                    // Section 3: Phone Number
                    _buildPhoneSection(),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            // Bottom Button
            _buildFooterButton(),
            // Error Notification
            if (_showErrorNotification) _buildErrorBanner(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(width: 45), // Placeholder for symmetry
          Text(
            Loc.tr(AppStrings.selectLocation),
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF003D34),
            ),
          ),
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
              child: const Icon(Icons.arrow_forward, color: Color(0xFF003D34)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF003D34),
        ),
      ),
    );
  }

  Widget _buildAutoSelectionCard() {
    return GestureDetector(
      onTap: () {
        setState(() => _showErrorNotification = true);
        Future.delayed(const Duration(seconds: 4), () {
          if (mounted) setState(() => _showErrorNotification = false);
        });
      },
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00AD98), Color(0xFF006D60)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.near_me_outlined, color: Colors.white),
              const SizedBox(width: 12),
              Text(
                Loc.tr(AppStrings.selectLocation),
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeparator() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: Colors.grey[400])),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
                Loc.tr(AppStrings.or),
            style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 13),
          ),
        ),
        Expanded(child: Container(height: 1, color: Colors.grey[400])),
      ],
    );
  }

  Widget _buildManualInputCard() {
    String? fullLocation;
    if (_selectedState != null) {
      fullLocation = _selectedState;
      if (_selectedCity != null) {
        fullLocation = '$fullLocation - $_selectedCity';
        if (_selectedRegion != null) {
          fullLocation = '$fullLocation - $_selectedRegion';
        }
      }
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: _showLocationFlow,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFB),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              const Icon(Icons.location_on_outlined, color: Color(0xFF00AD98)),
              const SizedBox(width: 12),
              Text(
                fullLocation ??                 Loc.tr(AppStrings.enterLocationManually),

                style: GoogleFonts.inter(
                  color: fullLocation == null
                      ? Colors.grey[300]
                      : const Color(0xFF003D34),
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              const Icon(Icons.expand_more, color: Color(0xFF00AD98)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: ' *',
                  style: GoogleFonts.inter(color: Colors.red, fontSize: 14),
                ),
                TextSpan(
                  text: Loc.tr(AppStrings.phoneNumber),
                  style: GoogleFonts.inter(
                    color: const Color(0xFF003D34),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
              color: const Color(0xFFF8FAFB),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: '9xxxxxxxx',
                      hintStyle: GoogleFonts.inter(color: Colors.grey[300]),
                      border: InputBorder.none,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '+249',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF003D34),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Container(
        width: double.infinity,
        height: 70,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00AD98), Color(0xFF006D60)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00AD98).withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: Text(
              Loc.tr(AppStrings.saveLocation),
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            Loc.tr(AppStrings.enableLocationWarning),
            style: GoogleFonts.inter(
              fontSize: 14,
              color: const Color(0xFF003D34),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFFE0F2F1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.info_outline,
              size: 18,
              color: Color(0xFF00AD98),
            ),
          ),
        ],
      ),
    );
  }
}
