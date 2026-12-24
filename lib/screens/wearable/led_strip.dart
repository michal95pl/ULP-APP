import 'package:flutter/material.dart';
import 'package:mobile_app/communication/device_connection_guards.dart';
import 'package:mobile_app/communication/device_manager.dart';
import 'package:mobile_app/communication/devices_listener.dart';
import 'package:mobile_app/data/binds_file.dart';
import 'package:mobile_app/model/mobile/data/bind_mobile_data.dart';
import 'package:mobile_app/model/mobile/data/status_mobile_data.dart';
import 'package:mobile_app/model/mobile/data/strip_mobile_data.dart';
import 'package:mobile_app/screens/wearable/widgets/led_strip_panel.dart';
import 'package:mobile_app/utils/app_routes.dart';
import 'package:mobile_app/widgets/bottom_nav.dart';
import 'package:mobile_app/widgets/statistics_app_bar.dart';

class LedStripScreen extends StatefulWidget {
  const LedStripScreen({super.key});

  @override
  State<LedStripScreen> createState() => LedStripScreenState();
}

class LedStripScreenState extends State<LedStripScreen>
    with DevicesListener, RequiresMobileConnection {
  @override
  Widget build(BuildContext context) {
    var mobileStatus = DeviceManager.instance.lastMobileStatus;
    final StripMobileData stripData = mobileStatus?.stripData ?? StripMobileData.getDefaultData();
    final BindMobileData bindData = mobileStatus?.bindData ?? BindMobileData.getDefaultData();

    return Scaffold(
      appBar: StatisticsAppBar(
        isMobileConnected: DeviceManager.instance.mobile.isConnected,
        isStageConnected: DeviceManager.instance.stage.isConnected,
        isSynchEnabled: DeviceManager.instance.isSynchActive,
      ),
      bottomNavigationBar: BottomNav(
        currentRoute: AppRoutes.wearableLed, 
        isMobileConnected: DeviceManager.instance.mobile.isConnected,
        isStageConnected: DeviceManager.instance.stage.isConnected,
      ),
      backgroundColor: const Color.fromARGB(255, 40, 53, 87),
      body: Center(
        child: LedStripPanel(
          stripMobileData: stripData,
          bindMobileData: bindData,
          onChangedEffect: (effect) {
            DeviceManager.instance.mobile.sendGuaranteedEffect(0, effect.index);
          },
          onChangedBrightness: (brightness) {
            DeviceManager.instance.mobile.sendBrightness(0, brightness.toInt());
          },
          onEndChangedBrightness: (brightness) {
            DeviceManager.instance.mobile.sendGuaranteedBrightness(0, brightness.toInt());
          },
          onChangedSpeed: (speed) {
            DeviceManager.instance.mobile.sendSpeedEffect(0, speed.toInt());
          },
          onEndChangedSpeed: (speed) {
            DeviceManager.instance.mobile.sendGuaranteedSpeedEffect(0, speed.toInt());
          },
          onChangedColor1: (color) {
            DeviceManager.instance.mobile.sendColor(0, color);
          },
          onEndChangedColor1: (color) {
            DeviceManager.instance.mobile.sendGuaranteedColor(0, color);
          },
          onChangedColor2: (color) {
            DeviceManager.instance.mobile.sendColor(1, color);
          },
          onEndChangedColor2: (color) {
            DeviceManager.instance.mobile.sendGuaranteedColor(1, color);
          },
          onBindChanged: (index, bind) {
            DeviceManager.instance.mobile.sendGuaranteedBind(index, bind.index);
            BindsFile.writeBind(index, bind);
          },
          onBindColorChanged: (index, color) {
            DeviceManager.instance.mobile.sendGuaranteedBindColor(index, color);
            BindsFile.writeBindColor(index, color);
          },
          onBindsEnabled: (enable) {
            DeviceManager.instance.mobile.sendGuaranteedBindEnable(enable);
          },
        ),
      ),
    );
  }

  @override
  void onMobileConnectionChanged(bool isConnected) {
    super.onMobileConnectionChanged(isConnected);
    debugPrint("[LedStripScreenState] mobile connection status changed: $isConnected");
    setState(() {});
  }

  @override
  void onStageConnectionChanged(bool isConnected) {
    super.onStageConnectionChanged(isConnected);
    debugPrint("[LedStripScreenState] stage connection status changed: $isConnected");
    setState(() {});
  }

  @override
  void onMobileDataReceived(StatusMobileData data) {
    super.onMobileDataReceived(data);
    setState(() {});
  }

  @override
  void onMobileSynchStateChanged(bool state) {
    super.onMobileSynchStateChanged(state);
    debugPrint("[LedStripScreenState] mobile synch state changed: $state");
    setState(() {});
  }

  @override
  void onStageSynchStateChanged(bool state) {
    super.onStageSynchStateChanged(state);
    debugPrint("[LedStripScreenState] stage synch state changed: $state");
    setState(() {});
  }
}