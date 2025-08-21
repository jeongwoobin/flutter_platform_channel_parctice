import 'package:platform_channel_practice/domain/entity/result.dart';

abstract class BatteryRepository {
  Future<Result<int>> getBatteryLevel();
  Stream<Result<bool>> getBatteryCharging();
}
