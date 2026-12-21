import 'package:mobile_app/model/strip_effects.dart';

enum StageAddresableStripEffects implements StripEffects {
  color,
  rainbow,
  gradient,
  eq,
  vu;

  @override
  bool needsDualColorPicker() =>
      this == StageAddresableStripEffects.rainbow ||
      this == StageAddresableStripEffects.gradient ||
      this == StageAddresableStripEffects.eq ||
      this == StageAddresableStripEffects.vu;
}