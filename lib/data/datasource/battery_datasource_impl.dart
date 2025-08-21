import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:platform_channel_practice/data/datasource/battery_datasource.dart';

class BatteryDatasourceImpl extends BatteryDatasource {
  final _batteryChannel = "com.example.platform_channel_practice/battery";
  late final MethodChannel _batteryLevelChannel = MethodChannel(
    _batteryChannel,
  );
  late final EventChannel _batteryChargingChannel = EventChannel(
    "$_batteryChannel/charging",
  );

  @override
  Future<dynamic> getBatteryLevel() {
    try {
      return _batteryLevelChannel.invokeMethod("battery_level");
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<dynamic> getBatteryCharging() {
    log("getBatteryCharging Datasource");
    try {
      return _batteryChargingChannel.receiveBroadcastStream();
    } catch (e) {
      rethrow;
    }
  }
}
