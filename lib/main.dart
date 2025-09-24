import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:my_haven/presentation/%20screens/home/home_screen.dart';
import 'core/constants/hive_boxes.dart';
import 'core/services/hive_service.dart';
import 'core/cubits/thoughts/thoughts_cubit.dart';
import 'core/cubits/feelings/feelings_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();
  await Hive.openBox<String>(HiveBoxes.thoughtsBox);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThoughtsCubit()..init()),
        BlocProvider(create: (_) => FeelingsCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
