package com.example.platform_channel_practice

import BatteryIsChargingEventChannel
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel


const val MYTAG = "platformChannelPractice"
class MainActivity : FlutterActivity() {
    private val BATTERY_CHANNEL = "com.example.platform_channel_practice/battery"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            BATTERY_CHANNEL
        ).setMethodCallHandler(BatteryLevelMethodChannel(context))

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, "$BATTERY_CHANNEL/charging").setStreamHandler(BatteryIsChargingEventChannel(context))
    }
}
