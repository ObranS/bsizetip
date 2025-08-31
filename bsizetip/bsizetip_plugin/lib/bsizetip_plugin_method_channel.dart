import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'bsizetip_plugin_platform_interface.dart';

/// An implementation of [BSizeTipPluginPlatform] that uses method channels.
class MethodChannelBSizeTipPlugin extends BSizeTipPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('bsizetip_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  Future<String?> calculateBSizeFromBMI(int height, int weight) async {
    final result = await methodChannel.invokeMethod<String>(
      'calculateBSizeFromBMI',
      {'height': height, 'weight': weight},
    );
    return result;
  }

  @override
  Future<String?> getRandomBSize() async {
    final result = await methodChannel.invokeMethod<String>('getRandomBSize');
    return result;
  }
}
