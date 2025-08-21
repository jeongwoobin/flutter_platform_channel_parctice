import 'package:freezed_annotation/freezed_annotation.dart';

part 'battery_state.freezed.dart';

@freezed
abstract class BatteryState with _$BatteryState {
  const factory BatteryState({
    @Default(false) bool isLoading,
    @Default(null) String? batteryLevel,
    @Default(null) bool? isCharging,
  }) = _BatteryState;
}
