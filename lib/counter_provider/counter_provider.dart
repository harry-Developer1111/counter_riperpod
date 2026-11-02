
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Create Provider
final counterProvider = NotifierProvider<CounterNotifier, int>(CounterNotifier.new,);

// 2. Create Notifier class
class CounterNotifier extends Notifier<int> {

  // 3. Initial state
  @override
  int build() {
    return 0;
  }

  // 4. Increment
  void increment() {
    state++;
  }

  // 5. Decrement
  void decrement() {
    if (state > 0) {
      state--;
    }
  }

  // 6. Reset
  void reset() {
    state = 0;
  }
}
