import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/localization/presentation/cubit/locale_cubit.dart';
import 'package:pharmacy/config/services/injection_container.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/storage/cashhelper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/core/utils/styles.dart';

class LanguageSection extends StatelessWidget {
  const LanguageSection({super.key});

  void submitLang(BuildContext context, String lang) async {
    // Save selection
    await sl<CashHelper>().saveData(key: 'changeLang', value: true);
    await sl<CashHelper>().saveData(key: 'lanSelected', value: true);

    // Change locale via Cubit
    final localeCubit = sl<LocaleCubit>();
    if (lang == 'ar') {
      localeCubit.toArabic();
    } else {
      localeCubit.toEnglish();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        final isArabic = state.locale.languageCode == 'ar';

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
                    Loc.tr(context, AppStrings.language),
                    style: TextStyles.styleTealDarkSemiBold15(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Language Toggle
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
                        onTap: () => submitLang(context, 'ar'),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: isArabic
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF014d4d),
                                      Color(0xFF00897B),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : null,
                            borderRadius: BorderRadius.circular(26),
                            boxShadow: isArabic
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
                            "العربية",
                            style: isArabic
                                ? TextStyles.styleArabicWhiteBold14()
                                : TextStyles.styleEnglishGrey600Medium14(),
                          ),
                        ),
                      ),
                    ),
                    // English Button
                    Expanded(
                      child: GestureDetector(
                        onTap: () => submitLang(context, 'en'),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: !isArabic
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(26),
                            boxShadow: !isArabic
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
                            "English",
                            style: TextStyles.styleArabicBlackBold14(),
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
      },
    );
  }
}
