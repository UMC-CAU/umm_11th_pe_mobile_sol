import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../theme/app_text_styles.dart';
import '../view_models/about_view_model.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const routePath = '/my/about';

  @override
  Widget build(BuildContext context) {
    final versionLabel = context.watch<AboutViewModel>().versionLabel;

    return Scaffold(
      appBar: AppBar(title: const Text('앱 정보'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/movielog_logo.png',
                    width: 100,
                    height: 100,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'MovieLog',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  '버전 $versionLabel',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 28),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '영화 정보 · TMDB',
                          style: AppTextStyles.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        Image.asset(
                          'assets/logos/tmdb_logo.png',
                          width: 92,
                          fit: BoxFit.contain,
                          semanticLabel: 'TMDB',
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                          style: AppTextStyles.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        const SelectableText(
                          'https://www.themoviedb.org',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('오픈소스 라이선스', style: AppTextStyles.titleMedium),
                const SizedBox(height: 8),
                const Text(
                  'Manrope · Material Symbols',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => showLicensePage(
                    context: context,
                    applicationName: 'MovieLog',
                    applicationVersion: versionLabel,
                  ),
                  child: const Text('Flutter·패키지 라이선스 보기'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
