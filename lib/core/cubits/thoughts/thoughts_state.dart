part of 'thoughts_cubit.dart';

abstract class ThoughtsState {}

class ThoughtsLoading extends ThoughtsState {}

class ThoughtsLoaded extends ThoughtsState {
  final List<String> thoughts;

  ThoughtsLoaded(this.thoughts);
}

class ThoughtsBurned extends ThoughtsState {}
