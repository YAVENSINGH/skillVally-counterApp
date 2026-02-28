import 'package:counter_app/features/controller/counter_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final counterControllerProvider =
    NotifierProvider<CounterController, CounterState>(() {
      return CounterController();
    });

class CounterController extends Notifier<CounterState> {
  @override
  CounterState build() {
    return const CounterState();
  }

  void increment() {
    state = state.copyWith(count: state.count + 1);
  }

  void decrement() {
    state = state.copyWith(count: state.count - 1);
  }

  void reset() {
    state = state.copyWith(count: 0);
  }
}
