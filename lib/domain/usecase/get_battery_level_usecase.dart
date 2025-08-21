import 'package:platform_channel_practice/domain/entity/result.dart';
import 'package:platform_channel_practice/domain/repository/battery_repository.dart';

class GetBatteryLevelUsecase {
  GetBatteryLevelUsecase({required BatteryRepository batteryRepository})
    : _batteryRepository = batteryRepository;
  final BatteryRepository _batteryRepository;

  Future<Result<int>> call() => _batteryRepository.getBatteryLevel();
}
