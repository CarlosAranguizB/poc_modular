import 'package:dependencies/main.dart';
import 'package:flutter/material.dart';

part 'counter_two_event.dart';
part 'counter_two_state.dart';

class CounterTwoBloc extends Bloc<CounterTwoEvent, CounterTwoState> {
  CounterTwoBloc() : super(CounterTwoState()) {
    on<IncrementTwoEvent>(increment);
    on<DecrementTwoEvent>(decrement);
  }

  void increment(IncrementTwoEvent event, Emitter<CounterTwoState> emit) {
    emit(state.copyWith(counterValue: state.counterValue + 1));
  }

  void decrement(DecrementTwoEvent event, Emitter<CounterTwoState> emit) {
    emit(state.copyWith(counterValue: state.counterValue - 1));
  }
}
