import 'package:hive/hive.dart';

part 'feeling.g.dart';

@HiveType(typeId: 0)
class Feeling extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final List<String> duas;

  Feeling({required this.name, required this.duas});
}
