import 'dart:async';
import 'dart:developer';

import 'package:platform_channel_practice/domain/entity/result.dart';
import 'package:platform_channel_practice/domain/usecase/get_battery_charging_usecase.dart';
import 'package:platform_channel_practice/domain/usecase/get_battery_level_usecase.dart';
import 'package:platform_channel_practice/presentation/base_viewmodel.dart';
import 'package:platform_channel_practice/presentation/battery/battery_state.dart';

class BatteryViewmodel extends BaseViewModel<BatteryState> {
  BatteryViewmodel({
    required GetBatteryLevelUsecase getBatteryLevelUsecase,
    required GetBatteryChargingUsecase getBatteryChargingUsecase,
  }) : _getBatteryLevelUsecase = getBatteryLevelUsecase,
       _getBatteryChargingUsecase = getBatteryChargingUsecase,
       super(const BatteryState()) {
    getBatteryCharging();
  }

  final GetBatteryLevelUsecase _getBatteryLevelUsecase;
  final GetBatteryChargingUsecase _getBatteryChargingUsecase;

  @override
  void setLoading(bool isLoading) {}

  _setBatteryLevel({required int level}) {
    state = state.copyWith(batteryLevel: level.toString());
  }

  _setBatteryIsCharging({required bool isCharging}) {
    state = state.copyWith(isCharging: isCharging);
  }

  Future<void> getBatteryLevel() async {
    log("getBatteryLevel Start");
    await runWithResult<int, void>(
      () => _getBatteryLevelUsecase(),
      onSuccess: (level) => _setBatteryLevel(level: level),
      onFailure: (error) {
        log(error.toString());
      },
    );
  }

  late StreamSubscription _batteryChargingListener;
  getBatteryCharging() {
    log("getBatteryCharging Start");
    _batteryChargingListener = _getBatteryChargingUsecase().listen((onData) {
      log("charging: $onData");
      switch (onData) {
        case Success<bool>(:final data):
          _setBatteryIsCharging(isCharging: data);
          break;
        case Failure<bool>(:final error):
          log("charging: $error");
          break;
      }
    });
  }

  @override
  void dispose() {
    log("dispose");
    _batteryChargingListener.cancel();
    super.dispose();
  }
}
