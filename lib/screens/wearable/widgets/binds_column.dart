import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mobile_app/model/mobile/data/bind_mobile_data.dart';
import 'package:mobile_app/model/mobile/effects/mobile_binds.dart';
import 'package:mobile_app/utils/app_colors.dart';
import 'package:mobile_app/widgets/dual_color_picker.dart';
import 'package:mobile_app/widgets/effect_dropdown_button.dart';

class BindsColumn extends StatefulWidget {
  final BindMobileData bindMobileData;
  final void Function(int index, MobileBinds newBind) onBindChanged;
  final void Function(int index, Color newColor) onColorChanged;
  final ValueChanged<bool> onToggleEnabled;

  BindsColumn({
    super.key,
    required this.bindMobileData,
    required this.onBindChanged,
    required this.onColorChanged,
    required this.onToggleEnabled,
  }) : assert(bindMobileData.binds.length == bindMobileData.bindColors.length);

  @override
  State<BindsColumn> createState() => _BindsColumnState();
}

class _BindsColumnState extends State<BindsColumn> {
  late List<MobileBinds> _binds;
  late List<Color> _colors;
  late bool _isEnabled;

  @override
  void initState() {
    super.initState();
    _syncFromWidget(widget.bindMobileData);
  }

  @override
  void didUpdateWidget(covariant BindsColumn oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldData = oldWidget.bindMobileData;
    final newData = widget.bindMobileData;

    final hasChanged = oldData.isBindsEnabled != newData.isBindsEnabled ||
        !listEquals(oldData.binds, newData.binds) ||
        !listEquals(oldData.bindColors, newData.bindColors);

    if (hasChanged) {
      _syncFromWidget(newData);
    }
  }

  void _syncFromWidget(BindMobileData data) {
    _binds = List<MobileBinds>.from(data.binds);
    _colors = List<Color>.from(data.bindColors);
    _isEnabled = data.isBindsEnabled;
  }

@override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white12,
          width: 1.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Binds:',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 13.0),
          ...List.generate(_binds.length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  EffectDropdownButton<MobileBinds>(
                    currentEffect: _binds[index],
                    effects: MobileBinds.values,
                    onChanged: (newBind) {
                      setState(() => _binds[index] = newBind);
                      widget.onBindChanged(index, newBind);
                    },
                  ),
                  const SizedBox(width: 10.0),
                  GestureDetector(
                    onTap: () => _openColorPicker(index),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: _colors[index],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.white38,
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 4.0),
          SizedBox(
            height: 34,
            child: ElevatedButton(
              onPressed: () {
                final next = !_isEnabled;
                setState(() => _isEnabled = next);
                widget.onToggleEnabled(next);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _isEnabled ? AppColors.buttonColor : Colors.black26,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: _isEnabled ? AppColors.buttonColor : Colors.white24),
                ),
              ),
              child: Text(
                _isEnabled ? 'Disable' : 'Enable',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

    Future<void> _openColorPicker(int index) async {
    Color tempColor = _colors[index];

    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.cardBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: DualColorPicker(
              paletteHeight: 180.0,
              initialColor1: tempColor,
              initialColor2: tempColor,
              isDoubleColorMode: false,
              onChangedColor1: (color) => tempColor = color,
              onEndChangedColor1: (color) => tempColor = color,
              onChangedColor2: (_) {},
              onEndChangedColor2: (_) {},
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            FilledButton(
              onPressed: () {
                setState(() => _colors[index] = tempColor);
                widget.onColorChanged(index, tempColor);
                Navigator.of(context).pop();
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(AppColors.buttonColor),
              ),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}