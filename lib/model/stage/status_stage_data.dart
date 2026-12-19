import 'dart:convert';
import 'dart:ui';

import 'package:mobile_app/model/stage/effects/stage_addresable_strip_effects.dart';
import 'package:mobile_app/model/stage/effects/stage_analog_strip_effects.dart';
import 'package:mobile_app/model/stage/stage_strip_data.dart';

class StatusStageData {
  final List<StageStripData<StageAddresableStripEffects>> addressableStrips;
  final List<StageStripData<StageAnalogStripEffects>> analogStrips;
  bool synchEnabled;
  final int eqGain;
  final int eqPeakDecay;
  final int vuGain;
  final int vuPeakDecay;

  StatusStageData({
    required this.addressableStrips,
    required this.analogStrips,
    required this.synchEnabled,
    this.eqGain = 12,
    this.eqPeakDecay = 0,
    this.vuGain = 1,
    this.vuPeakDecay = 0,
  })  : assert(addressableStrips.length == 2, 'Addressable strips must have a length of 2'),
        assert(analogStrips.length == 2, 'Analog strips must have a length of 2'),
        assert(eqGain >= 0 && eqGain <= 100, 'eqGain must be in range 0..100'),
        assert(eqPeakDecay >= 0 && eqPeakDecay <= 100, 'eqPeakDecay must be in range 0..100'),
        assert(vuGain >= 0 && vuGain <= 100, 'vuGain must be in range 0..100'),
        assert(vuPeakDecay >= 0 && vuPeakDecay <= 100, 'vuPeakDecay must be in range 0..100');

  static int _parseInt0To100(dynamic rawValue, int fallback) {
    return (rawValue as num? ?? fallback).toInt().clamp(0, 100);
  }

  static Color _parseRgb(dynamic colorJson) {
    if (colorJson is! Map<String, dynamic>) {
      return const Color.fromARGB(255, 0, 0, 0);
    }
    return Color.fromARGB(
      255,
      (colorJson['r'] as num? ?? 0).toInt().clamp(0, 255),
      (colorJson['g'] as num? ?? 0).toInt().clamp(0, 255),
      (colorJson['b'] as num? ?? 0).toInt().clamp(0, 255),
    );
  }

  static T _parseEnum<T extends Enum>(List<T> values, dynamic rawValue) {
    final index = (rawValue as num? ?? 0).toInt();
    if (index < 0 || index >= values.length) {
      return values.first;
    }
    return values[index];
  }

  static StageStripData<TEffect> _parseStrip<TEffect extends Enum>(
    dynamic item,
    List<TEffect> effectValues,
  ) {
    final map = item is Map<String, dynamic> ? item : const <String, dynamic>{};

    return StageStripData<TEffect>(
      brightness: _parseInt0To100(map['brightness'], 100),
      effect: _parseEnum(effectValues, map['effect']),
      senitivity: _parseInt0To100(map['sensitivity'], 0),
      treshold: _parseInt0To100(map['threshold'], 0),
      smoothness: _parseInt0To100(map['smoothness'], 0),
      speedEffect: _parseInt0To100(map['speedEffect'], 0),
      color1: _parseRgb(map['color1']),
      color2: _parseRgb(map['color2']),
    );
  }

  static StatusStageData getStatusData(String data) {
    final Map<String, dynamic> statusData = jsonDecode(data) as Map<String, dynamic>;

    final rawAddressable = (statusData['addressableStrips'] as List<dynamic>? ?? const []);
    final rawAnalog = (statusData['analogStrips'] as List<dynamic>? ?? const []);

    final parsedAddressable = rawAddressable
        .map((item) => _parseStrip(item, StageAddresableStripEffects.values))
        .toList();

    final parsedAnalog = rawAnalog
        .map((item) => _parseStrip(item, StageAnalogStripEffects.values))
        .toList();

    return StatusStageData(
      addressableStrips: parsedAddressable,
      analogStrips: parsedAnalog,
      synchEnabled: statusData['synch'] as bool? ?? false,
      eqGain: statusData['eqGain'] as int,
      eqPeakDecay: statusData['eqPeakDecay'] as int,
      vuGain: statusData['vuGain'] as int,
      vuPeakDecay: statusData['vuPeakDecay'] as int,
    );
  }
}