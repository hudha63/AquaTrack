import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/user_profile_provider.dart';

class AgeScreen extends ConsumerStatefulWidget {
  const AgeScreen({super.key});

  @override
  ConsumerState<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends ConsumerState<AgeScreen> {
  final Color primaryBlue = const Color(0xFF42A5F5);

  late FixedExtentScrollController ageController;

  @override
  void initState() {
    super.initState();

    ageController = FixedExtentScrollController(initialItem: 15);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFF42A5F5),
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  void dispose() {
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedAge = ref.watch(ageProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                progressStep(Icons.wc, 'Male', true),
                progressStep(Icons.calendar_month, 'Age', true),
                progressStep(Icons.alarm, '--', false),
                progressStep(Icons.nightlight_round, '--', false),
              ],
            ),
            const SizedBox(height: 48),
            const Text(
              'Your age',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          
          const Spacer(),
          
          SizedBox(
            height: 230,
            child: ListWheelScrollView(itemExtent: itemExtent, children: children),
          )}

  Widget progressStep(IconData icon, String label, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          Container(
            width: 65,
            height: 55,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF42A5F5) : Colors.grey.shade400,
              borderRadius: BorderRadius.circular(12),
              border: isActive
                  ? Border.all(color: Colors.orange, width: 2)
                  : null,
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              color: isActive ? const Color(0xFF42A5F5) : Colors.black,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
