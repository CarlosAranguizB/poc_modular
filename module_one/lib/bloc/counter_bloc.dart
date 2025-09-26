import 'package:dependencies/main.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

@lazySingleton
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState()) {
    on<IncrementEvent>(increment);
    on<DecrementEvent>(decrement);
  }

  void increment(IncrementEvent event, Emitter<CounterState> emit) {
    emit(
      state.copyWith(
        counterValue: state.counterValue + 1,
      ),
    );
  }

  void decrement(DecrementEvent event, Emitter<CounterState> emit) {
    emit(
      state.copyWith(
        counterValue: state.counterValue - 1,
      ),
    );
  }
}
