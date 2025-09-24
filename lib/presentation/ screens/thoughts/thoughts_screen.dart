import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/cubits/thoughts/thoughts_cubit.dart';
import '../../widgets/burn_animation.dart';

class ThoughtsScreen extends StatefulWidget {
  const ThoughtsScreen({Key? key}) : super(key: key);

  @override
  State<ThoughtsScreen> createState() => _EmptyThoughtScreenState();
}

class _EmptyThoughtScreenState extends State<ThoughtsScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _burning = false;

  Future<void> _burnThoughts() async {
    setState(() => _burning = true);

    await Future.delayed(const Duration(seconds: 2));

    await context.read<ThoughtsCubit>().burnAll();

    _controller.clear();

    setState(() => _burning = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.lightprimary,
      appBar: AppBar(
        title: const Text('فرّغ أفكارك'),
        backgroundColor: AppTheme.primary,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    style: theme.textTheme.bodyLarge,
                    decoration: InputDecoration(
                      hintText: 'اكتب كل ما يجول بخاطرك هنا...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (!_burning)
                  Row(
                    children: [
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: Icon(
                            Icons.local_fire_department,
                            color: AppTheme.red,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primary,
                          ),
                          onPressed: _burnThoughts,
                          label: Text(
                            'حرق',
                            style: TextStyle(color: AppTheme.accent),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (_burning) Positioned.fill(child: BurnAnimation()),
        ],
      ),
    );
  }
}
