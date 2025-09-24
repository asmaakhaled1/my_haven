import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class DuaContainer extends StatelessWidget {
  final String duaText;

  const DuaContainer({Key? key, required this.duaText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.lightprimary, AppTheme.mediumprimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: AppTheme.accent.withOpacity(0.3), width: 1),
      ),
      child: Text(
        duaText,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyLarge?.copyWith(
          height: 1.6,
          fontWeight: FontWeight.w500,
          color: AppTheme.darkGray,
        ),
      ),
    );
  }
}
