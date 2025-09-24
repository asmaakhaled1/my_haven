import 'package:hive_flutter/hive_flutter.dart';
import '../models/feeling.dart';
import '../models/thought.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(FeelingAdapter());
    Hive.registerAdapter(ThoughtAdapter());

    await Hive.openBox<Feeling>('feelingsBox');
    await Hive.openBox<Thought>('thoughtsBox');
  }
}
