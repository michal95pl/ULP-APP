import 'dart:ui';

import 'package:mobile_app/model/mobile/effects/mobile_display_effects.dart';

class DisplayMobileData {
  String displayText;
  Color textColor;
  double textSpeed;
  Color eqColor;

  double displayBrightness;
  MobileDisplayEffects displayEffect;

  DisplayMobileData({
    required this.displayText,
    required this.textColor,
    required this.textSpeed,
    required this.eqColor,
    required this.displayBrightness,
    required this.displayEffect,
  });

  factory DisplayMobileData.getDefaultData() {
    return DisplayMobileData(
      displayText: '',
      textColor: const Color.fromARGB(255, 255, 255, 255),
      textSpeed: 50,
      eqColor: const Color.fromARGB(255, 255, 0, 0),
      displayBrightness: 0.0,
      displayEffect: MobileDisplayEffects.matrix,
    );
  }

  factory DisplayMobileData.fromJson(Map<String, dynamic> json) {
    return DisplayMobileData(
      displayText: json['displayText'] as String,
      textColor: Color.fromARGB(
        255,
        json['textColor']['r'] as int,
        json['textColor']['g'] as int,
        json['textColor']['b'] as int,
      ),
      textSpeed: (json['textspeed'] as num).toDouble(),
      eqColor: Color.fromARGB(
        255,
        json['eqColor']['r'] as int,
        json['eqColor']['g'] as int,
        json['eqColor']['b'] as int,
      ),
      displayBrightness: (json['displayBrightness'] as num).toDouble(),
      displayEffect: MobileDisplayEffects.values[json['displayEffect'] as int],
    );
  }
}