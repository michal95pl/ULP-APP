import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile_app/model/mobile/data/bind_mobile_data.dart';
import 'package:mobile_app/model/mobile/effects/mobile_binds.dart';
import 'package:path_provider/path_provider.dart';

class BindsFile {
  static File? file;

  static Future<void> openFile(String path) async {
    Directory appDirectory = await getApplicationDocumentsDirectory();
    file = File('${appDirectory.path}/$path');

    if (!await file!.exists()) {
      await file!.create(recursive: true);
      final defaultData = BindMobileData.getDefaultData();
      await file!.writeAsString(jsonEncode(_toJson(defaultData)));
    }
  }

  static BindMobileData readBinds() {
    try {
      final contents = file!.readAsStringSync();
      final Map<String, dynamic> data = jsonDecode(contents);
      return BindMobileData.fromJson(data);
    } catch (e) {
      debugPrint("[BindsFile] error: $e");
    }
    return BindMobileData.getDefaultData();
  }

  static void writeBind(int index, MobileBinds bind) {
    try {
      final contents = file!.readAsStringSync();
      final Map<String, dynamic> data = jsonDecode(contents);
      data['binds'][index] = bind.index;
      file!.writeAsStringSync(jsonEncode(data));
    } catch (e) {
      debugPrint("[BindsFile] error: $e");
    }
  }

  static void writeBindColor(int index, Color color) {
    try {
      final contents = file!.readAsStringSync();
      final Map<String, dynamic> data = jsonDecode(contents);
      data['bindColors'][index] = _colorToJson(color);
      file!.writeAsStringSync(jsonEncode(data));
    } catch (e) {
      debugPrint("[BindsFile] error: $e");
    }
  }

  static Map<String, dynamic> _toJson(BindMobileData data) {
    return {
      'bindsEnabled': data.isBindsEnabled,
      'binds': data.binds.map((b) => b.index).toList(),
      'bindColors': data.bindColors.map(_colorToJson).toList(),
    };
  }

  static Map<String, int> _colorToJson(Color color) {
    return {
      'r': (color.r * 255.0).round().clamp(0, 255),
      'g': (color.g * 255.0).round().clamp(0, 255),
      'b': (color.b * 255.0).round().clamp(0, 255),
    };
  }
}