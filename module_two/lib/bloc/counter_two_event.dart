part of 'counter_two_bloc.dart';

@immutable
sealed class CounterTwoEvent {}

class IncrementTwoEvent extends CounterTwoEvent {}

class DecrementTwoEvent extends CounterTwoEvent {}
