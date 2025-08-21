import 'dart:developer';

import 'package:platform_channel_practice/domain/entity/result.dart';
import 'package:platform_channel_practice/domain/repository/battery_repository.dart';

class GetBatteryChargingUsecase {
  GetBatteryChargingUsecase({required BatteryRepository batteryRepository})
    : _batteryRepository = batteryRepository;
  final BatteryRepository _batteryRepository;

  Stream<Result<bool>> call() {
    log("usecase");
    return _batteryRepository.getBatteryCharging();
  }
}
