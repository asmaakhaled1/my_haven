import 'package:hive/hive.dart';

part 'thought.g.dart';

@HiveType(typeId: 1)
class Thought extends HiveObject {
  @HiveField(0)
  final String text;

  @HiveField(1)
  final DateTime createdAt;

  Thought({required this.text, required this.createdAt});
}
