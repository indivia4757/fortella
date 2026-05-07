import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../services/language_service.dart';

/// 공통 언어 선택 위젯
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageService>(
      builder: (context, languageService, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            popupMenuTheme: const PopupMenuThemeData(
              color: AppColors.surface,
              textStyle: TextStyle(color: AppColors.textPrimary),
            ),
          ),
          child: PopupMenuButton<String>(
            icon: const Icon(Icons.language, color: AppColors.textPrimary),
            onSelected: (String code) => languageService.changeLanguage(code),
            itemBuilder: (BuildContext context) {
              return LanguageService.supportedLanguages.map((language) {
                final isSelected =
                    languageService.currentLocale.languageCode == language['code'];
                return PopupMenuItem<String>(
                  value: language['code'],
                  child: Row(
                    children: [
                      Text(language['flag']!, style: const TextStyle(fontSize: 18)),
                      const SizedBox(width: 10),
                      Text(
                        language['name']!,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      if (isSelected) ...[
                        const Spacer(),
                        const Icon(Icons.check, size: 16, color: AppColors.accent),
                      ],
                    ],
                  ),
                );
              }).toList();
            },
          ),
        );
      },
    );
  }
}
