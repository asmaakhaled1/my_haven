import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/cubits/feelings/feelings_cubit.dart';
import '../../widgets/primary_button.dart';
import 'dua_screen.dart';

class FeelingsListScreen extends StatelessWidget {
  const FeelingsListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final feelingsEntries = FeelingsCubit.feelingsMap.entries.toList();

    return Scaffold(
      backgroundColor: AppTheme.lightprimary,
      appBar: AppBar(
        title: const Text('اختر شعورك'),
        backgroundColor: AppTheme.primary,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: feelingsEntries.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final entry = feelingsEntries[index];
          final feeling = entry.key;
          final emoji = entry.value;

          return PrimaryButton(
            label: '$emoji  $feeling ',
            isOutlined: true,
            onPressed: () {
              context.read<FeelingsCubit>().selectFeeling(feeling);

              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DuaScreen(feeling: feeling)),
              );
            },
          );
        },
      ),
    );
  }
}
