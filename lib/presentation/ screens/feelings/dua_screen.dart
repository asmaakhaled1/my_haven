import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/dua_data.dart';
import '../../widgets/dua_container.dart';

class DuaScreen extends StatelessWidget {
  final String feeling;

  const DuaScreen({super.key, required this.feeling});

  @override
  Widget build(BuildContext context) {
    final duas = duaData[feeling] ?? [];

    return Scaffold(
      backgroundColor: AppTheme.lightprimary,
      appBar: AppBar(
        title: Text('أدعية $feeling'),
        backgroundColor: AppTheme.primary,
      ),
      body: duas.isEmpty
          ? const Center(
              child: Text(
                'لا توجد أدعية لهذا الشعور حالياً',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: duas.length,
              itemBuilder: (_, i) => DuaContainer(duaText: duas[i]),
            ),
    );
  }
}
