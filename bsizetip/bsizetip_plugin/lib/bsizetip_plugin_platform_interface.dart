import 'package:flutter/services.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'bsizetip_plugin_method_channel.dart';

abstract class BSizeTipPluginPlatform extends PlatformInterface {
  /// Constructs a BSizeTipPluginPlatform.
  BSizeTipPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static BSizeTipPluginPlatform _instance = MethodChannelBSizeTipPlugin();

  /// The method channel used to interact with the native platform.
  static const MethodChannel _methodChannel = MethodChannel('bsizetip_plugin');

  /// The default instance of [BSizeTipPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelBSizeTipPlugin].
  static BSizeTipPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [BSizeTipPluginPlatform] when
  /// they register themselves.
  static set instance(BSizeTipPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() async {
    final version = await _methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  Future<String?> calculateBSizeFromBMI(int height, int weight) async {
    final result = await _methodChannel.invokeMethod<String>(
      'calculateBSizeFromBMI',
      {'height': height, 'weight': weight},
    );
    return result;
  }

  Future<String?> getRandomBSize() async {
    final result = await _methodChannel.invokeMethod<String>('getRandomBSize');
    return result;
  }
}
