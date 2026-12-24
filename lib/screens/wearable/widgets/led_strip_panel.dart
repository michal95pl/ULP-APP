import 'package:flutter/material.dart';
import 'package:mobile_app/model/mobile/data/bind_mobile_data.dart';
import 'package:mobile_app/model/mobile/data/strip_mobile_data.dart';
import 'package:mobile_app/model/mobile/effects/mobile_binds.dart';
import 'package:mobile_app/model/mobile/effects/mobile_strip_effects.dart';
import 'package:mobile_app/screens/wearable/widgets/binds_column.dart';
import 'package:mobile_app/utils/app_colors.dart';
import 'package:mobile_app/widgets/dual_color_picker.dart';
import 'package:mobile_app/widgets/effect_dropdown_button.dart';
import 'package:mobile_app/widgets/text_slider.dart';

class LedStripPanel extends StatefulWidget {
  final StripMobileData stripMobileData;
  final BindMobileData bindMobileData;

  final ValueChanged<MobileStripEffect> onChangedEffect;
  final ValueChanged<double> onChangedBrightness;
  final ValueChanged<double> onEndChangedBrightness;
  final ValueChanged<double> onChangedSpeed;
  final ValueChanged<double> onEndChangedSpeed;
  final ValueChanged<Color> onChangedColor1;
  final ValueChanged<Color> onEndChangedColor1;
  final ValueChanged<Color> onChangedColor2;
  final ValueChanged<Color> onEndChangedColor2;

  final void Function(int index, MobileBinds newBind) onBindChanged;
  final void Function(int index, Color newColor) onBindColorChanged;
  final ValueChanged<bool> onBindsEnabled;

  const LedStripPanel({
    super.key,
    required this.stripMobileData,
    required this.bindMobileData,
    required this.onChangedEffect,
    required this.onChangedBrightness,
    required this.onEndChangedBrightness,
    required this.onChangedSpeed,
    required this.onEndChangedSpeed,
    required this.onChangedColor1,
    required this.onEndChangedColor1,
    required this.onChangedColor2,
    required this.onEndChangedColor2,
    required this.onBindChanged,
    required this.onBindColorChanged,
    required this.onBindsEnabled,
  });

  @override
  State<LedStripPanel> createState() => _LedStripPanelState();
}

class _LedStripPanelState extends State<LedStripPanel> {
  late int _brightness;
  late int _speed;
  late MobileStripEffect _currentEffect;
  late Color _color1;
  late Color _color2;

  @override
  void initState() {
    super.initState();
    _syncFromWidget(widget.stripMobileData);
  }

  @override
  void didUpdateWidget(covariant LedStripPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.stripMobileData != widget.stripMobileData) {
      _syncFromWidget(widget.stripMobileData);
    }
  }

  void _syncFromWidget(StripMobileData data) {
    _brightness = data.brightness;
    _speed = data.speedEffect;
    _currentEffect = data.effect;
    _color1 = data.firstColor;
    _color2 = data.secondColor;
  }

  bool get _isCurrentEffectSpeedEnabled =>
      _currentEffect == MobileStripEffect.rainbow ||
      _currentEffect == MobileStripEffect.gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.cardBackgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isCurrentEffectSpeedEnabled) ...[
            TextVerticalSlider(
              key: const ValueKey('speed'),
              isHorizontal: true,
              initialValue: _speed.toDouble().clamp(0.0, 100.0),
              label: 'Speed',
              maxValue: 100,
              color: AppColors.yellowButton,
              onChanged: (value) {
                _speed = value.toInt();
                widget.onChangedSpeed(value);
              },
              onChangeEnd: (value) {
                _speed = value.toInt();
                widget.onEndChangedSpeed(value);
              },
            ),
            const SizedBox(height: 12.0),
          ],
          DualColorPicker(
            paletteHeight: 200.0,
            initialColor1: _color1,
            initialColor2: _color2,
            isDoubleColorMode: _currentEffect.needsDualColorPicker(),
            onChangedColor1: (color) {
              _color1 = color;
              widget.onChangedColor1(color);
            },
            onEndChangedColor1: (color) {
              _color1 = color;
              widget.onEndChangedColor1(color);
            },
            onChangedColor2: (color) {
              _color2 = color;
              widget.onChangedColor2(color);
            },
            onEndChangedColor2: (color) {
              _color2 = color;
              widget.onEndChangedColor2(color);
            },
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BindsColumn(
                bindMobileData: widget.bindMobileData,
                onBindChanged: widget.onBindChanged,
                onColorChanged: widget.onBindColorChanged,
                onToggleEnabled: widget.onBindsEnabled,
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  EffectDropdownButton<MobileStripEffect>(
                    currentEffect: _currentEffect,
                    effects: MobileStripEffect.values,
                    onChanged: (newEffect) {
                      setState(() => _currentEffect = newEffect);
                      widget.onChangedEffect(newEffect);
                    },
                  ),
                  const SizedBox(height: 12.0),
                  TextVerticalSlider(
                    key: const ValueKey('brightness'),
                    initialValue: _brightness.toDouble().clamp(0.0, 100.0),
                    label: 'Brightness',
                    maxValue: 100,
                    color: AppColors.navBarActiveColor,
                    onChanged: (value) {
                      _brightness = value.toInt();
                      widget.onChangedBrightness(value);
                    },
                    onChangeEnd: (value) {
                      _brightness = value.toInt();
                      widget.onEndChangedBrightness(value);
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}