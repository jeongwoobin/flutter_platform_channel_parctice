import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:platform_channel_practice/data/datasource/battery_datasource.dart';
import 'package:platform_channel_practice/data/datasource/battery_datasource_impl.dart';
import 'package:platform_channel_practice/data/repository/battery_repository_impl.dart';
import 'package:platform_channel_practice/domain/repository/battery_repository.dart';
import 'package:platform_channel_practice/domain/usecase/get_battery_charging_usecase.dart';
import 'package:platform_channel_practice/domain/usecase/get_battery_level_usecase.dart';
import 'package:platform_channel_practice/presentation/battery/battery_state.dart';
import 'package:platform_channel_practice/presentation/battery/battery_viewmodel.dart';

final batteryDataSourceProvider = Provider<BatteryDatasource>(
  (ref) => BatteryDatasourceImpl(),
);

final batteryRepositoryProvider = Provider<BatteryRepository>(
  (ref) => BatteryRepositoryImpl(
    batteryDatasource: ref.read(batteryDataSourceProvider),
  ),
);

final getBatteryChargingUsecase = Provider<GetBatteryChargingUsecase>(
  (ref) => GetBatteryChargingUsecase(
    batteryRepository: ref.read(batteryRepositoryProvider),
  ),
);
final getBatteryLevelUsecase = Provider<GetBatteryLevelUsecase>(
  (ref) => GetBatteryLevelUsecase(
    batteryRepository: ref.read(batteryRepositoryProvider),
  ),
);

final batteryViewModelProvider =
    StateNotifierProvider<BatteryViewmodel, BatteryState>(
      (ref) => BatteryViewmodel(
        getBatteryLevelUsecase: ref.read(getBatteryLevelUsecase),
        getBatteryChargingUsecase: ref.read(getBatteryChargingUsecase),
      ),
    );
