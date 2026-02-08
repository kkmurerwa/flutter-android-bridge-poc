import 'dart:async';
import 'package:flutter/services.dart';

class PrinterBridge {
  static const MethodChannel _method =
  MethodChannel('com.example/printer');

  static const EventChannel _events =
  EventChannel('com.example/printer_events');

  Stream<dynamic>? _statusStream;

  Future<void> init() async {
    await _method.invokeMethod('init');
  }

  Stream<dynamic> statusStream() {
    _statusStream ??= _events.receiveBroadcastStream();
    return _statusStream!;
  }
}
