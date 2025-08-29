import 'package:flutter/services.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'bsizetip_plugin_method_channel.dart';

abstract class BsizetipPluginPlatform extends PlatformInterface {
  /// Constructs a BsizetipPluginPlatform.
  BsizetipPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static BsizetipPluginPlatform _instance = MethodChannelBsizetipPlugin();

  /// The method channel used to interact with the native platform.
  static const MethodChannel _methodChannel = MethodChannel('bsizetip_plugin');

  /// The default instance of [BsizetipPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelBsizetipPlugin].
  static BsizetipPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [BsizetipPluginPlatform] when
  /// they register themselves.
  static set instance(BsizetipPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() async {
    final version = await _methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  Future<String?> calculateBSizeFromBMI(int height, int weight) async {
    final result = await _methodChannel.invokeMethod<String>('calculateBSizeFromBMI', {
      'height': height,
      'weight': weight,
    });
    return result;
  }

  Future<String?> getRandomBSize() async {
    final result = await _methodChannel.invokeMethod<String>('getRandomBSize');
    return result;
  }
}
