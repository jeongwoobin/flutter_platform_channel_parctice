abstract class BatteryDatasource {
  Future<dynamic> getBatteryLevel();
  Stream<dynamic> getBatteryCharging();
}
