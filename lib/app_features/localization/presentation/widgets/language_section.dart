import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pharmacy/app_features/localization/presentation/cubit/locale_cubit.dart';
import 'package:pharmacy/config/services/injection_container.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/storage/cashhelper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';

class LanguageSection extends StatefulWidget {
  const LanguageSection({super.key});

  @override
  State<LanguageSection> createState() => _LanguageSectionState();
}

class _LanguageSectionState extends State<LanguageSection> {
  bool _isArabic = true;
  void submitLang(BuildContext context, String lang) {
    sl<CashHelper>().saveData(key: 'changeLang', value: true).then((value) {
      print('changeLang saved: true');
      sl<CashHelper>().saveData(key: 'lanSelected', value: true);
      print('lanSelected saved: true');
    });

    if (lang == 'ar') {
      BlocProvider.of<LocaleCubit>(context).toArabic();
    } else {
      BlocProvider.of<LocaleCubit>(context).toEnglish();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.language,
                  color: Color(0xFF00AD98),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                Loc.tr(AppStrings.language),

                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF004D40),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          /// Language Toggle
          Container(
            height: 55,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                // Arabic Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isArabic = true;
                      });
                      submitLang(context, 'ar');
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: _isArabic
                            ? const LinearGradient(
                                colors: [Color(0xFF014d4d), Color(0xFF00897B)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: _isArabic
                            ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : [],
                      ),
                      child: Text(
                        Loc.tr(AppStrings.arabic),

                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: _isArabic
                              ? FontWeight.bold
                              : FontWeight.w500,
                          color: _isArabic ? Colors.white : Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                ),

                // English Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isArabic = false;
                      });
                      submitLang(context, 'en');
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: !_isArabic ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: !_isArabic
                            ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : [],
                      ),
                      child: Text(
                     Loc.tr(AppStrings.english),
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: !_isArabic
                              ? FontWeight.bold
                              : FontWeight.w500,
                          color: !_isArabic
                              ? const Color(0xFF004D40)
                              : Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
