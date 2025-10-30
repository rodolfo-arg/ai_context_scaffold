import 'package:flutter_bloc/flutter_bloc.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(const AppState());

  void incrementCounter() => emit(state.copyWith(counter: state.counter + 1));
  void resetCounter() => emit(state.copyWith(counter: 0));
}

class AppState {
  const AppState({this.counter = 0});

  final int counter;

  AppState copyWith({int? counter}) => AppState(counter: counter ?? this.counter);
}
