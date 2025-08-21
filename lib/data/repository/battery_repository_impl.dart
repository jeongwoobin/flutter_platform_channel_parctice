import 'dart:developer';

import 'package:platform_channel_practice/data/datasource/battery_datasource.dart';
import 'package:platform_channel_practice/domain/entity/exception.dart';
import 'package:platform_channel_practice/domain/entity/result.dart';
import 'package:platform_channel_practice/domain/repository/battery_repository.dart';
import 'package:platform_channel_practice/domain/utils/safe_call.dart';

class BatteryRepositoryImpl extends BatteryRepository {
  BatteryRepositoryImpl({required BatteryDatasource batteryDatasource})
    : _batteryDatasource = batteryDatasource;
  final BatteryDatasource _batteryDatasource;

  @override
  Future<Result<int>> getBatteryLevel() {
    return safeFuture<int>(
      api: _batteryDatasource.getBatteryLevel,
      converter: (dynamic data) {
        if (data is int) {
          return data;
        }
        // 변환 실패 시 명시적으로 예외를 던져 handleError가 잡도록 함
        throw CastException("${data.runtimeType}");
      },
    );
  }

  @override
  Stream<Result<bool>> getBatteryCharging() {
    log("repo charging");

    return safeStream<bool>(
      api: _batteryDatasource.getBatteryCharging,
      converter: (dynamic data) {
        if (data is bool) {
          return data;
        }
        throw CastException("${data.runtimeType}");
      },
    );
  }
}
