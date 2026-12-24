import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mobile_app/model/mobile/data/display_mobile_data.dart';
import 'package:mobile_app/model/mobile/data/strip_mobile_data.dart';
import 'package:mobile_app/model/mobile/effects/mobile_binds.dart';

class BindMobileData {

  final bool isBindsEnabled;
  final List<MobileBinds> binds;
  final List<Color> bindColors;

  BindMobileData({
    required this.isBindsEnabled,
    required this.binds,
    required this.bindColors,
  });

  factory BindMobileData.getDefaultData() {
    return BindMobileData(
      isBindsEnabled: false,
      bindColors: [Colors.red, Colors.green, Colors.blue],
      binds: [MobileBinds.flash, MobileBinds.rainbow, MobileBinds.eq],
    );
  }

    factory BindMobileData.fromJson(Map<String, dynamic> json) {
    return BindMobileData(
      isBindsEnabled: json['bindsEnabled'] as bool,
      bindColors: (json['bindColors'] as List<dynamic>).map((c) => Color.fromARGB(
        255,
        c['r'] as int,
        c['g'] as int,
        c['b'] as int,
      )).toList(),
      binds: (json['binds'] as List<dynamic>).map((e) => MobileBinds.values[e as int]).toList()
    );
  }

}