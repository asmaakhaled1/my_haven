import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../../core/constants/hive_boxes.dart';

part 'thoughts_state.dart';

class ThoughtsCubit extends Cubit<ThoughtsState> {
  ThoughtsCubit() : super(ThoughtsLoading());

  late Box<String> _thoughtsBox;

  Future<void> init() async {
    _thoughtsBox = Hive.box<String>(HiveBoxes.thoughtsBox);
    loadThoughts();
  }

  void loadThoughts() {
    final thoughts = _thoughtsBox.values.toList();
    emit(ThoughtsLoaded(thoughts));
  }

  Future<void> addThought(String content) async {
    await _thoughtsBox.add(content);
    loadThoughts();
  }

  Future<void> deleteThought(int index) async {
    await _thoughtsBox.deleteAt(index);
    loadThoughts();
  }

  Future<void> burnAll() async {
    await _thoughtsBox.clear();
    emit(ThoughtsBurned());
    emit(ThoughtsLoaded([]));
  }
}
