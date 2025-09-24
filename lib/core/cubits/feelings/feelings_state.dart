part of 'feelings_cubit.dart';

abstract class FeelingsState {}

class FeelingsInitial extends FeelingsState {}

class FeelingSelected extends FeelingsState {
  final String selectedFeeling;

  FeelingSelected(this.selectedFeeling);
}
