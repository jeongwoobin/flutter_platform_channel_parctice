import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:platform_channel_practice/di/provider.dart';

class BatteryScreen extends ConsumerStatefulWidget {
  const BatteryScreen({super.key});

  @override
  ConsumerState<BatteryScreen> createState() => _BatteryScreenState();
}

class _BatteryScreenState extends ConsumerState<BatteryScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                ref.read(batteryViewModelProvider.notifier).getBatteryLevel();
              },
              child: Text(
                "배터리 상태: ${ref.watch(batteryViewModelProvider).batteryLevel}",
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "충전 상태: ${ref.watch(batteryViewModelProvider).isCharging}",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
