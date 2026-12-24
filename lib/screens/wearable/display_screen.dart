import 'package:flutter/material.dart';
import 'package:mobile_app/communication/device_connection_guards.dart';
import 'package:mobile_app/communication/device_manager.dart';
import 'package:mobile_app/communication/devices_listener.dart';
import 'package:mobile_app/model/mobile/data/display_mobile_data.dart';
import 'package:mobile_app/model/mobile/data/status_mobile_data.dart';
import 'package:mobile_app/model/mobile/effects/mobile_display_effects.dart';
import 'package:mobile_app/screens/wearable/widgets/led_matrix/led_matrix_card.dart';
import 'package:mobile_app/screens/wearable/widgets/led_matrix/led_matrix_control_card.dart';
import 'package:mobile_app/screens/wearable/widgets/led_matrix/led_matrix_manager.dart';
import 'package:mobile_app/screens/wearable/widgets/text_matrix_card.dart';
import 'package:mobile_app/utils/app_routes.dart';
import 'package:mobile_app/widgets/bottom_nav.dart';
import 'package:mobile_app/widgets/statistics_app_bar.dart';

class DisplayScreen extends StatefulWidget {

  const DisplayScreen({super.key});

  @override
  State<DisplayScreen> createState() => DisplayScreenState();
}

class DisplayScreenState extends State<DisplayScreen>
  with DevicesListener, RequiresMobileConnection { 

  static const int displayId = 1;

  DisplayMobileData currentDisplayData = DeviceManager.instance.lastMobileStatus?.displayData ?? DisplayMobileData.getDefaultData();

  void _onEffectChanged(MobileDisplayEffects? effect) {
    setState(() {
      currentDisplayData.displayEffect = effect!;
    });
    DeviceManager.instance.mobile.sendGuaranteedEffect(displayId, effect!.index);
  }

  void _onBrightnessChanged(double brightness) {
    currentDisplayData.displayBrightness = brightness;
    DeviceManager.instance.mobile.sendBrightness(displayId, brightness.toInt());
  }

  void _onColorChanged(Color color) {
    if (currentDisplayData.displayEffect == MobileDisplayEffects.matrix) {
      LedMatrixManager.instance.backController.selectedColor = color;
    } else if (currentDisplayData.displayEffect == MobileDisplayEffects.text) {
      DeviceManager.instance.mobile.sendDisplayTextColor(displayId, color);
      currentDisplayData.textColor = color;
    } else if (currentDisplayData.displayEffect == MobileDisplayEffects.eq) {
      DeviceManager.instance.mobile.sendDisplayColor(displayId, color);
    }
  }

  void _onColorChangeEnd(Color color) {
    if (currentDisplayData.displayEffect == MobileDisplayEffects.text) {
      DeviceManager.instance.mobile.sendGuaranteedDisplayTextColor(displayId, color);
    } else if (currentDisplayData.displayEffect == MobileDisplayEffects.eq) {
      DeviceManager.instance.mobile.sendGuaranteedDisplayColor(displayId, color);
    }
  }

  @override
  Widget build(BuildContext context) {

    Color initialColor;
    if (currentDisplayData.displayEffect == MobileDisplayEffects.text) {
      initialColor = currentDisplayData.textColor;
    } else if (currentDisplayData.displayEffect == MobileDisplayEffects.matrix) {
      initialColor = LedMatrixManager.instance.backController.selectedColor;
    } else {
      initialColor = currentDisplayData.eqColor;
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: StatisticsAppBar(
        isMobileConnected: DeviceManager.instance.mobile.isConnected,
        isStageConnected: DeviceManager.instance.stage.isConnected,
        isSynchEnabled: DeviceManager.instance.isSynchActive
      ),
      bottomNavigationBar: BottomNav(currentRoute: AppRoutes.wearableDisplay, isMobileConnected: DeviceManager.instance.mobile.isConnected, isStageConnected: DeviceManager.instance.stage.isConnected),
      backgroundColor: const Color.fromARGB(255, 40, 53, 87),
      body: Center (
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(height: 15),
              
              if (currentDisplayData.displayEffect == MobileDisplayEffects.text)
              TextMatrixCard(
                initialText: currentDisplayData.displayText,
                initialSpeed: currentDisplayData.textSpeed,
                onTextSend: (String text) {
                  currentDisplayData.displayText = text;
                  DeviceManager.instance.mobile.sendGuaranteedDisplayText(displayId, text);
                },
                onSpeedChanged: (speed) => DeviceManager.instance.mobile.sendSpeedEffect(1, speed.toInt()),
                onSpeedChangeEnd: (speed) => DeviceManager.instance.mobile.sendSpeedEffect(1, speed.toInt()),
              ),

              if (currentDisplayData.displayEffect == MobileDisplayEffects.matrix)
              Expanded(
                  child: LedMatrixCard(
                    controller: LedMatrixManager.instance.backController,
                    onSend: () {
                      DeviceManager.instance.mobile.sendGuaranteedAllDisplayFrame(displayId, LedMatrixManager.instance.backController.getAllFramesAsBytes());
                    },
                  ),
                ),

              const SizedBox(height: 10),
              LedMatrixControlCard(
                currentEffect: currentDisplayData.displayEffect,
                initialBrightness: currentDisplayData.displayBrightness,
                initialColor: initialColor,
                onEffectChanged: _onEffectChanged,
                onBrightnessChanged: _onBrightnessChanged,
                onBrightnessChangeEnd: (double brightness) => DeviceManager.instance.mobile.sendGuaranteedBrightness(displayId, brightness.toInt()),
                onColorChanged: _onColorChanged,
                onColorChangeEnd: _onColorChangeEnd,
                isSynchEnabled: DeviceManager.instance.isSynchActive,
              ),
              const SizedBox(height: 15),
            ],
          ),
        ), 
      ),
    );
  }

  @override
  void onMobileConnectionChanged(bool isConnected) {
    super.onMobileConnectionChanged(isConnected);
    debugPrint("[DisplayScreenState] mobile connection status changed: $isConnected");
    setState(() {});
  }

  @override
  void onStageConnectionChanged(bool isConnected) {
    super.onStageConnectionChanged(isConnected);
    debugPrint("[DisplayScreenState] stage connection status changed: $isConnected");
    setState(() {});
  }

  @override
  void onMobileDataReceived(StatusMobileData data) {
    super.onMobileDataReceived(data);
    debugPrint("[DisplayScreenState] mobile data received: $data");
    currentDisplayData = data.displayData;
    setState(() {});
  }

  @override
  void onStageSynchStateChanged(bool state) {
    super.onStageSynchStateChanged(state);
    debugPrint("[DisplayScreenState] stage synch state changed: $state");
    setState(() {});
  }

  @override
  void onMobileSynchStateChanged(bool state) {
    super.onMobileSynchStateChanged(state);
    debugPrint("[DisplayScreenState] mobile synch state changed: $state");
    setState(() {});
  }
}
