part of 'counter_two_bloc.dart';

class CounterTwoState {
  final int counterValue;
  CounterTwoState({this.counterValue = 0});

  CounterTwoState copyWith({int? counterValue}) {
    return CounterTwoState(counterValue: counterValue ?? this.counterValue);
  }
}
