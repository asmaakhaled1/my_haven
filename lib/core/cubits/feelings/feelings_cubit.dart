import 'package:flutter_bloc/flutter_bloc.dart';

part 'feelings_state.dart';

class FeelingsCubit extends Cubit<FeelingsState> {
  FeelingsCubit() : super(FeelingsInitial());

  static const Map<String, String> feelingsMap = {
    'سعادة': '😊',
    'حزن': '😞',
    'غضب': '😡',
    'قلق': '😥',
    'حيرة': '🤔',
    'حب': '🥰',
    'ضعف إيمان': '😣',
    'مرض': '🤧',
    'عدم صبر': '🙁',
    'هم': '😓',
    'راحة': '😇',
    'رضى': '😌',
    'ضعف': '😖',
    'خوف': '😰',
    'دراسة': '🤓',
    'كسل': '😑',
  };

  void selectFeeling(String feeling) {
    emit(FeelingSelected(feeling));
  }
}
