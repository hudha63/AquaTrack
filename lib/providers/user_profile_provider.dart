import 'package:flutter_riverpod/flutter_riverpod.dart';

class GenderNotifier extends Notifier<String> {
  @override
  String build() {
    return 'Male';
  }

  void selectGender(String gender) {
    state = gender;
  }
}

final genderProvider = NotifierProvider<GenderNotifier, String>(
  () => GenderNotifier(),
);

class AgeNotifier extends Notifier<int> {
  @override
  int build() {
    return 25;
  }

  void SelectAge(int age) {
    state = age;
  }
}

final ageProvider = NotifierProvider<AgeNotifier, int>(() => AgeNotifier());
