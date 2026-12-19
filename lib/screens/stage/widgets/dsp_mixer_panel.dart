import 'package:flutter/material.dart';
import 'package:mobile_app/utils/app_colors.dart';
import 'package:mobile_app/widgets/effect_dropdown_button.dart';
import 'package:mobile_app/widgets/text_slider.dart';

enum DspMode { eq, vu }

class DspMixerPanel extends StatefulWidget {
  final int eqGain;
  final int eqPeakDecay;
  final int vuGain;
  final int vuPeakDecay;

  final ValueChanged<double>? onChangedEqGain;
  final ValueChanged<double>? onChangedEndEqGain;

  final ValueChanged<double>? onChangedEqDecay;
  final ValueChanged<double>? onChangedEndEqDecay;

  final ValueChanged<double>? onChangedVuGain;
  final ValueChanged<double>? onChangedEndVuGain;

  final ValueChanged<double>? onChangedVuDecay;
  final ValueChanged<double>? onChangedEndVuDecay;

  const DspMixerPanel({
    super.key,
    required this.eqGain,
    required this.eqPeakDecay,
    required this.vuGain,
    required this.vuPeakDecay,
    this.onChangedEqGain,
    this.onChangedEndEqGain,
    this.onChangedEqDecay,
    this.onChangedEndEqDecay,
    this.onChangedVuGain,
    this.onChangedEndVuGain,
    this.onChangedVuDecay,
    this.onChangedEndVuDecay,
  });

  @override
  State<DspMixerPanel> createState() => _DspMixerPanelState();
}

class _DspMixerPanelState extends State<DspMixerPanel> {
  DspMode _mode = DspMode.eq;

  late double _eqGain;
  late double _eqPeakDecay;
  late double _vuGain;
  late double _vuPeakDecay;

  @override
  void initState() {
    super.initState();
    _eqGain = widget.eqGain.toDouble();
    _eqPeakDecay = widget.eqPeakDecay.toDouble();
    _vuGain = widget.vuGain.toDouble();
    _vuPeakDecay = widget.vuPeakDecay.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final isEq = _mode == DspMode.eq;

    final gainValue = isEq ? _eqGain : _vuGain;
    final decayValue = isEq ? _eqPeakDecay : _vuPeakDecay;

    final onChangedGain = isEq ? widget.onChangedEqGain : widget.onChangedVuGain;
    final onChangedEndGain = isEq ? widget.onChangedEndEqGain : widget.onChangedEndVuGain;

    final onChangedDecay = isEq ? widget.onChangedEqDecay : widget.onChangedVuDecay;
    final onChangedEndDecay = isEq ? widget.onChangedEndEqDecay : widget.onChangedEndVuDecay;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'DSP',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 60,
                child: EffectDropdownButton<DspMode>(
                  currentEffect: _mode,
                  effects: DspMode.values,
                  onChanged: (value) {
                    setState(() => _mode = value);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextVerticalSlider(
            key: ValueKey('gain_${_mode.name}'),
            initialValue: gainValue.clamp(0.0, 100.0),
            label: 'Gain',
            maxValue: 100,
            color: AppColors.navBarActiveColor,
            onChanged: (value) {
              setState(() {
                if (isEq) {
                  _eqGain = value;
                } else {
                  _vuGain = value;
                }
              });
              onChangedGain?.call(value);
            },
            onChangeEnd: (value) {
              setState(() {
                if (isEq) {
                  _eqGain = value;
                } else {
                  _vuGain = value;
                }
              });
              onChangedEndGain?.call(value);
            },
            isHorizontal: true,
          ),
          const SizedBox(height: 18),
          TextVerticalSlider(
            key: ValueKey('decay_${_mode.name}'),
            initialValue: decayValue.clamp(0.0, 100.0),
            label: 'Decay',
            maxValue: 100,
            color: AppColors.navBarActiveColor,
            onChanged: (value) {
              final clamped = value.clamp(0.0, 100.0);
              setState(() {
                if (isEq) {
                  _eqPeakDecay = clamped;
                } else {
                  _vuPeakDecay = clamped;
                }
              });
              onChangedDecay?.call(clamped);
            },
            onChangeEnd: (value) {
              final clamped = value.clamp(0.0, 100.0);
              setState(() {
                if (isEq) {
                  _eqPeakDecay = clamped;
                } else {
                  _vuPeakDecay = clamped;
                }
              });
              onChangedEndDecay?.call(clamped);
            },
            isHorizontal: true,
          ),
        ],
      ),
    );
  }

  @override
  void didUpdateWidget(covariant DspMixerPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.eqGain != widget.eqGain) {
      _eqGain = widget.eqGain.toDouble();
    }
    if (oldWidget.eqPeakDecay != widget.eqPeakDecay) {
      _eqPeakDecay = widget.eqPeakDecay.toDouble();
    }
    if (oldWidget.vuGain != widget.vuGain) {
      _vuGain = widget.vuGain.toDouble();
    }
    if (oldWidget.vuPeakDecay != widget.vuPeakDecay) {
      _vuPeakDecay = widget.vuPeakDecay.toDouble();
    }
  }
}