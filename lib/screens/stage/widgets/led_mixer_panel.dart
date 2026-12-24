import 'package:flutter/material.dart';
import 'package:mobile_app/model/stage/stage_strip_data.dart';
import 'package:mobile_app/model/stage/effects/stage_addresable_strip_effects.dart';
import 'package:mobile_app/model/stage/effects/stage_analog_strip_effects.dart';
import 'package:mobile_app/screens/stage/widgets/led_mixer_channel.dart';
import 'package:mobile_app/utils/app_colors.dart';
import 'package:mobile_app/widgets/dual_color_picker.dart';
import 'package:mobile_app/widgets/text_slider.dart';

class LedMixerPanel extends StatefulWidget {
  final List<StageStripData<StageAddresableStripEffects>> addresableDataStrips;
  final List<StageStripData<StageAnalogStripEffects>> analogDataStrips;

  final Function(int, StageAddresableStripEffects) onChangedAddresableEffect;
  final Function(int, StageAnalogStripEffects) onChangedAnalogEffect;
  final Function(int, double) onChangedSlider;
  final Function(int, double) endChangedSlider;
  final Function(int, double) onChangedSpeed;
  final Function(int, double) endChangedSpeed;
  final Function(int, Color) onChangedColor1;
  final Function(int, Color) endChangedColor1;
  final Function(int, Color) onChangedColor2;
  final Function(int, Color) endChangedColor2;
  
  const LedMixerPanel({super.key, 
    required this.addresableDataStrips, 
    required this.analogDataStrips,
    required this.onChangedAddresableEffect,
    required this.onChangedAnalogEffect,
    required this.onChangedSlider,
    required this.endChangedSlider,
    required this.onChangedSpeed,
    required this.endChangedSpeed,
    required this.onChangedColor1,
    required this.endChangedColor1,
    required this.onChangedColor2,
    required this.endChangedColor2,
  }) 
    : assert(addresableDataStrips.length == 2, 'Addresable strips must have a length of 2'),
      assert(analogDataStrips.length == 2, 'Analog strips must have a length of 2');

  @override
  State<LedMixerPanel> createState() => _LedMixerPanelState();
}

class _LedMixerPanelState extends State<LedMixerPanel> {

  late List<int> _channelBrightness;
  late List<int> _channelSpeed;
  final List<bool> _channelSelected = List.generate(4, (index) => false);
  late List<StageAnalogStripEffects> _analogEffects;
  late List<StageAddresableStripEffects> _addresableEffects;
  late List<Color> _colors1;
  late List<Color> _colors2;

  @override
  void initState() {
    super.initState();
    _channelSelected[0] = true;
    _analogEffects = widget.analogDataStrips.map((s) => s.effect).toList();
    _addresableEffects = widget.addresableDataStrips.map((s) => s.effect).toList();

    _colors1 = widget.addresableDataStrips.map((s) => s.color1).toList() + 
                      widget.analogDataStrips.map((s) => s.color1).toList();

    _colors2 = widget.addresableDataStrips.map((s) => s.color2).toList() + 
                      widget.analogDataStrips.map((s) => s.color2).toList();

    _channelBrightness = widget.addresableDataStrips.map((s) => s.brightness).toList() + 
                      widget.analogDataStrips.map((s) => s.brightness).toList();

    _channelSpeed = widget.addresableDataStrips.map((s) => s.speedEffect).toList() +
        widget.analogDataStrips.map((s) => s.speedEffect).toList();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant LedMixerPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    _analogEffects = widget.analogDataStrips.map((s) => s.effect).toList();
    _addresableEffects = widget.addresableDataStrips.map((s) => s.effect).toList();

    _colors1 = widget.addresableDataStrips.map((s) => s.color1).toList() + 
                       widget.analogDataStrips.map((s) => s.color1).toList();
                       
    _colors2 = widget.addresableDataStrips.map((s) => s.color2).toList() + 
                       widget.analogDataStrips.map((s) => s.color2).toList();
    
    _channelBrightness = widget.addresableDataStrips.map((s) => s.brightness).toList() + 
                       widget.analogDataStrips.map((s) => s.brightness).toList();

    _channelSpeed = widget.addresableDataStrips.map((s) => s.speedEffect).toList() +
        widget.analogDataStrips.map((s) => s.speedEffect).toList();

  }

  void _onAddresableChangedEffect(int channelIndex, StageAddresableStripEffects newEffect) {
    setState(() {
      _addresableEffects[channelIndex] = newEffect;
    });
    widget.onChangedAddresableEffect(channelIndex, newEffect);
  }

  void _onAnalogChangedEffect(int channelIndex, StageAnalogStripEffects newEffect) {
    setState(() {
      _analogEffects[channelIndex-2] = newEffect;
    });
    widget.onChangedAnalogEffect(channelIndex, newEffect);
  }

  void _activeChannelChanged(int channelIndex) {
    setState(() {
      _channelSelected.fillRange(0, _channelSelected.length, false);
      _channelSelected[channelIndex] = true;
    });
  }

  void _onChangedColor1(Color newColor) {
    widget.onChangedColor1(_channelSelected.indexOf(true), newColor);
    _colors1[_channelSelected.indexOf(true)] = newColor;
  }

  void _endChangedColor1(Color newColor) {
    widget.endChangedColor1(_channelSelected.indexOf(true), newColor);
  }

  void _onChangedColor2(Color newColor) {
    widget.onChangedColor2(_channelSelected.indexOf(true), newColor);
    _colors2[_channelSelected.indexOf(true)] = newColor;
  }

  void _endChangedColor2(Color newColor) {
    widget.endChangedColor2(_channelSelected.indexOf(true), newColor);
  }

  void _onChangedSlider(int channelIndex, double newValue) {
    _channelBrightness[channelIndex] = newValue.toInt();
    widget.onChangedSlider(channelIndex, newValue);
  }

  void _onChangedSpeed(int channelIndex, double newValue) {
    setState(() {
      _channelSpeed[channelIndex] = newValue.toInt();
    });
    widget.onChangedSpeed(channelIndex, newValue);
  }

  void _endChangedSpeed(int channelIndex, double newValue) {
    setState(() {
      _channelSpeed[channelIndex] = newValue.toInt();
    });
    widget.endChangedSpeed(channelIndex, newValue);
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _channelSelected.indexOf(true);

    return Container(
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
      child: SingleChildScrollView( 
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: 8),
            if (_isCurrentEffectSpeedEnabled)
            Padding(
              padding: const EdgeInsets.only(bottom: 6.0),
              child: TextVerticalSlider(
                key: ValueKey('speed'),
                isHorizontal: true,
                initialValue: _channelSpeed[selectedIndex].toDouble(),
                label: 'Speed',
                maxValue: 100,
                color: AppColors.yellowButton,
                onChanged: (value) => _onChangedSpeed(selectedIndex, value),
                onChangeEnd: (value) => _endChangedSpeed(selectedIndex, value),
              ),
            ),
            DualColorPicker(
              paletteHeight: 200.0,
              initialColor1: _colors1[selectedIndex],
              initialColor2: _colors2[selectedIndex],
              onChangedColor1: _onChangedColor1,
              onEndChangedColor1: _endChangedColor1,
              onChangedColor2: _onChangedColor2,
              onEndChangedColor2: _endChangedColor2,
              isDoubleColorMode: _isCurrentEffectDualColor,
            ),
            const SizedBox(height: 15.0),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ... List.generate(2, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: LedMixerChannel<StageAddresableStripEffects>(
                      sliderInitValue: _channelBrightness[index],
                      channelName: 'D${index + 1}',
                      channelIndex: index,
                      isSelected: _channelSelected[index],
                      currentEffect: _addresableEffects[index],
                      effects: StageAddresableStripEffects.values,
                      onChangedEffect: _onAddresableChangedEffect,
                      onChangedSlider: _onChangedSlider,
                      endChangedSlider: widget.endChangedSlider,
                      activeChannelChanged: _activeChannelChanged,
                    ),
                  );
                }),

                ... List.generate(2, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: LedMixerChannel<StageAnalogStripEffects>(
                      sliderInitValue: _channelBrightness[index + 2],
                      channelName: 'A${index + 1}',
                      channelIndex: index+2,
                      isSelected: _channelSelected[index+2],
                      currentEffect: _analogEffects[index],
                      effects: StageAnalogStripEffects.values,
                      onChangedEffect: _onAnalogChangedEffect,
                      onChangedSlider: _onChangedSlider,
                      endChangedSlider: widget.endChangedSlider,
                      activeChannelChanged: _activeChannelChanged,
                    ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  bool get _isCurrentEffectDualColor {
    final selectedIndex = _channelSelected.indexOf(true);
    if (selectedIndex == -1) return false;

    if (selectedIndex < 2) {
      return _addresableEffects[selectedIndex].needsDualColorPicker();
    } else {
      return _analogEffects[selectedIndex - 2].needsDualColorPicker();
    }
  }

  bool get _isCurrentEffectSpeedEnabled {
    final selectedIndex = _channelSelected.indexOf(true);
    if (selectedIndex == -1) return false;

    if (selectedIndex < 2) {
      final effect = _addresableEffects[selectedIndex];
      return effect == StageAddresableStripEffects.rainbow ||
          effect == StageAddresableStripEffects.gradient;
    } else {
      final effect = _analogEffects[selectedIndex - 2];
      return effect == StageAnalogStripEffects.rainbow;
    }
  }
}