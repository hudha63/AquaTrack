import 'package:flutter_riverpod/flutter_riverpod.dart';

class WaterNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void addWater() {
    state = state + 250;
  }
}

final waterProvider = NotifierProvider<WaterNotifier, int>(
  () {
  return WaterNotifier();
}, 
);
