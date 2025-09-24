import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/primary_button.dart';
import '../feelings/feelings_list_screen.dart';
import '../thoughts/thoughts_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.lightprimary,
      appBar: AppBar(
        title: Center(
          child: Text(
            '♡ لَا تَحْزَنْ إِنَّ اللَّهَ مَعَنَا ',
            style: theme.textTheme.headlineLarge,
          ),
        ),
        backgroundColor: AppTheme.primary,
        foregroundColor: AppTheme.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 15),
              Text(
                'أهلاً بك 🌿',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'اختر ما يناسب شعورك الآن  ',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const Spacer(),

              PrimaryButton(
                label: 'ماذا تشعر؟',
                icon: Icons.mood,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const FeelingsListScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              PrimaryButton(
                label: 'فرّغ أفكارك',
                icon: Icons.edit_note_rounded,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ThoughtsScreen()),
                  );
                },
              ),

              const Spacer(),

              Text(
                ' 💙خذ نفسًا عميقًا… أنت في أمان هنا',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.mediumGray,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
