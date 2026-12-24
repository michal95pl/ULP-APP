import 'package:flutter/material.dart';
import 'package:mobile_app/communication/device_connection_guards.dart';
import 'package:mobile_app/communication/device_manager.dart';
import 'package:mobile_app/communication/devices_listener.dart';
import 'package:mobile_app/model/stage/stage_strip_data.dart';
import 'package:mobile_app/model/stage/effects/stage_addresable_strip_effects.dart';
import 'package:mobile_app/model/stage/effects/stage_analog_strip_effects.dart';
import 'package:mobile_app/screens/stage/widgets/dsp_mixer_panel.dart';
import 'package:mobile_app/screens/stage/widgets/led_mixer_panel.dart';
import 'package:mobile_app/utils/app_routes.dart';
import 'package:mobile_app/widgets/bottom_nav.dart';
import 'package:mobile_app/model/stage/status_stage_data.dart';
import 'package:mobile_app/widgets/statistics_app_bar.dart';

class StageLedStripScreen extends StatefulWidget {
  const StageLedStripScreen({super.key});

  @override
  State<StageLedStripScreen> createState() => StageLedStripScreenState();
}

class StageLedStripScreenState extends State<StageLedStripScreen> 
with DevicesListener, RequiresStageConnection {

  @override
  Widget build(BuildContext context) {
  List<StageStripData<StageAddresableStripEffects>> addresableStrips = 
    DeviceManager.instance.lastStageStatus?.addressableStrips ?? 
    List.generate(
      2,
      (index) => StageStripData.getDefaultData(
        StageAddresableStripEffects.color,
      ),
    );

  List<StageStripData<StageAnalogStripEffects>> analogStrips = 
    DeviceManager.instance.lastStageStatus?.analogStrips ??
    List.generate(
      2,
      (index) => StageStripData.getDefaultData(
        StageAnalogStripEffects.color,
      ),
    );

    return Scaffold(
      appBar: StatisticsAppBar(
        isMobileConnected: DeviceManager.instance.mobile.isConnected, 
        isStageConnected: DeviceManager.instance.stage.isConnected, 
        isSynchEnabled: DeviceManager.instance.isSynchActive
      ),
      bottomNavigationBar: BottomNav(currentRoute: AppRoutes.stageLed, isMobileConnected: DeviceManager.instance.mobile.isConnected, isStageConnected: DeviceManager.instance.stage.isConnected),
      backgroundColor: const Color.fromARGB(255, 40, 53, 87),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DspMixerPanel(
              eqGain: DeviceManager.instance.lastStageStatus!.eqGain,
              eqPeakDecay: DeviceManager.instance.lastStageStatus!.eqPeakDecay, 
              vuGain: DeviceManager.instance.lastStageStatus!.vuGain,
              vuPeakDecay: DeviceManager.instance.lastStageStatus!.vuPeakDecay, 
              onChangedEqGain: (v) => DeviceManager.instance.stage.sendEQGain(v.toInt()),
              onChangedEndEqGain: (v) => DeviceManager.instance.stage.sendGuaranteedEQGain(v.toInt()),
              onChangedEqDecay: (v) =>
                  DeviceManager.instance.stage.sendEQDecay(v.toInt()),
              onChangedEndEqDecay: (v) =>
                  DeviceManager.instance.stage.sendGuaranteedEQDecay(v.toInt()),
              onChangedVuGain: (v) =>
                  DeviceManager.instance.stage.sendVUGain(v.toInt()),
              onChangedEndVuGain: (v) =>
                  DeviceManager.instance.stage.sendGuaranteedVUGain(v.toInt()),
              onChangedVuDecay: (v) =>
                  DeviceManager.instance.stage.sendVUDecay(v.toInt()),
              onChangedEndVuDecay: (v) =>
                  DeviceManager.instance.stage.sendGuaranteedVUDecay(v.toInt()),
            ),
            LedMixerPanel(
              addresableDataStrips: addresableStrips,
              analogDataStrips: analogStrips,
              onChangedAddresableEffect: (channelIndex, newEffect) {
                DeviceManager.instance.stage
                    .sendGuaranteedEffect(channelIndex, newEffect.index);
              },
              onChangedAnalogEffect: (channelIndex, newEffect) {
                DeviceManager.instance.stage
                    .sendGuaranteedEffect(channelIndex, newEffect.index);
              },
              onChangedSlider: (channelIndex, newValue) {
                DeviceManager.instance.stage
                    .sendBrightness(channelIndex, newValue.toInt());
              },
              endChangedSlider: (channelIndex, newValue) {
                DeviceManager.instance.stage
                    .sendGuaranteedBrightness(channelIndex, newValue.toInt());
              },
              onChangedColor1: (channelIndex, newColor) {
                DeviceManager.instance.stage.sendColor(channelIndex, newColor);
              },
              endChangedColor1: (channelIndex, newColor) {
                DeviceManager.instance.stage
                    .sendGuaranteedColor(channelIndex, newColor);
              },
              onChangedColor2: (channelIndex, newColor) {
                DeviceManager.instance.stage
                    .sendColor(channelIndex + 4, newColor);
              },
              endChangedColor2: (channelIndex, newColor) {
                DeviceManager.instance.stage
                    .sendGuaranteedColor(channelIndex + 4, newColor);
              }, 
              onChangedSpeed: (channelIndex, speedEffect) {
                DeviceManager.instance.stage.sendSpeedEffect(channelIndex, speedEffect.toInt());
              }, 
              endChangedSpeed: (channelIndex, speedEffect) {
                DeviceManager.instance.stage.sendGuaranteedSpeedEffect(channelIndex, speedEffect.toInt());
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onMobileConnectionChanged(bool isConnected) {
    super.onMobileConnectionChanged(isConnected);
    debugPrint("[StageLedStripScreenState] mobile connection status changed: $isConnected");
    setState(() {});
  }

  @override
  void onStageConnectionChanged(bool isConnected) {
    super.onStageConnectionChanged(isConnected);
    debugPrint("[StageLedStripScreenState] stage connection status changed: $isConnected");
    setState(() {});
  }

  @override
  void onMobileSynchStateChanged(bool state) {
    super.onMobileSynchStateChanged(state);
    debugPrint("[StageLedStripScreenState] mobile synch state changed: $state");
    setState(() {});
  }

  @override
  void onStageDataReceived(StatusStageData data) {
    super.onStageDataReceived(data);
    setState(() {});
  }

  @override
  void onStageSynchStateChanged(bool state) {
    super.onStageSynchStateChanged(state);
    debugPrint("[StageLedStripScreenState] stage synch state changed: $state");
    setState(() {});
  }

}