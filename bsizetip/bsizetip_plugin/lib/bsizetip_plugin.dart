import 'bsizetip_plugin_platform_interface.dart';

class BSizeTipPlugin {
  Future<String?> getPlatformVersion() {
    return BSizeTipPluginPlatform.instance.getPlatformVersion();
  }

  Future<String?> calculateBSizeFromBMI(int height, int weight) {
    return BSizeTipPluginPlatform.instance.calculateBSizeFromBMI(
      height,
      weight,
    );
  }

  Future<String?> getRandomBSize() {
    return BSizeTipPluginPlatform.instance.getRandomBSize();
  }
}
