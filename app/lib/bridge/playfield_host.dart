import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'playfield_host.g.dart';

enum PlayfieldHost { android, ios, other }

@Riverpod(keepAlive: true)
PlayfieldHost playfieldHost(Ref ref) {
  if (kIsWeb) {
    return PlayfieldHost.other;
  }
  if (Platform.isAndroid) {
    return PlayfieldHost.android;
  }
  if (Platform.isIOS) {
    return PlayfieldHost.ios;
  }
  return PlayfieldHost.other;
}
