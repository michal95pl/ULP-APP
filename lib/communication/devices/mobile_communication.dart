
// This class is responsible for communication with the mobile ULP
import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:mobile_app/communication/model/receive_command_type.dart';
import 'package:mobile_app/communication/model/send_command_type.dart';
import 'package:mobile_app/communication/devices/device_communication.dart';
import 'package:mobile_app/communication/model/host_type.dart';
import 'package:mobile_app/model/mobile/data/status_mobile_data.dart';
import 'package:mobile_app/utils/color_extensions.dart';

class MobileCommunication 
  extends DeviceCommunication<StatusMobileData> {

  final StreamController<Uint8List> _receivedBackDisplayDataController = StreamController<Uint8List>.broadcast();

  Stream<Uint8List> get receivedBackDisplayDataStream => _receivedBackDisplayDataController.stream;

  MobileCommunication(super.connection) {
    receivedDataStream.listen((packet) {
      if (packet.commandType.startsWith(ReceiveCommandType.writeDisplayFrame.code)) {
        Uint8List payload = packet.payload;
        // check displayID
        if (payload[0] == 1) {
          final Uint8List frameData = Uint8List.view(
            payload.buffer,
            payload.offsetInBytes + 1,
            payload.lengthInBytes - 1,
          );
          _receivedBackDisplayDataController.add(frameData);
        }
      }
    });
  }

  @override
  StatusMobileData parseData(String rawData) {
    return StatusMobileData.getStatusData(rawData);
  }

  @override
  bool isValidHostType(HostType hostType) {
    return hostType.isMobile;
  }

  /// Send display text to the server.
  Future<void> sendGuaranteedDisplayText(int displayId, String text) =>
    connection.sendGuaranteedCommand(SendCommandType.writeDisplayText.code, <int>[displayId, ...text.codeUnits]);

  Future<void> sendGuaranteedAllDisplayFrame(int displayId, List<int> frameData) =>
    connection.sendGuaranteedCommand(SendCommandType.writeDisplayFrame.code, <int>[displayId, ...frameData]);

  Future<void> sendRequestDisplayFrame(int displayId) =>
    connection.sendGuaranteedCommand(SendCommandType.readDisplayFrame.code, <int>[displayId]);

  Future<void> sendDisplayColor(int index, Color color) =>
    connection.sendCommand(SendCommandType.writeDisplayColor.code, <int>[index, color.redInt, color.greenInt, color.blueInt]);

  Future<void> sendGuaranteedDisplayColor(int index, Color color) =>
    connection.sendGuaranteedCommand(SendCommandType.writeDisplayColor.code, <int>[index, color.redInt, color.greenInt, color.blueInt]);

  Future<void> sendDisplayTextColor(int index, Color color) =>
    connection.sendCommand(SendCommandType.writeDisplayTextColor.code, <int>[index, color.redInt, color.greenInt, color.blueInt]);

  Future<void> sendGuaranteedDisplayTextColor(int index, Color color) =>
    connection.sendGuaranteedCommand(SendCommandType.writeDisplayTextColor.code, <int>[index, color.redInt, color.greenInt, color.blueInt]);

  Future<void> sendGuaranteedBind(int index, int effectIndex) =>
    connection.sendGuaranteedCommand(SendCommandType.writeBind.code, <int>[index, effectIndex]);

  Future<void> sendGuaranteedBindEnable(bool enable) =>
    connection.sendGuaranteedCommand(SendCommandType.writeBindEnable.code, <int>[enable? 1 : 0]);

  Future<void> sendGuaranteedBindColor(int index, Color color) =>
    connection.sendGuaranteedCommand(SendCommandType.writeBindColor.code, <int>[index, color.redInt, color.greenInt, color.blueInt]);
}