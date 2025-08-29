
import 'bsizetip_plugin_platform_interface.dart';

class BsizetipPlugin {
  Future<String?> getPlatformVersion() {
    return BsizetipPluginPlatform.instance.getPlatformVersion();
  }

  Future<String?> calculateBSizeFromBMI(int height, int weight) {
    return BsizetipPluginPlatform.instance.calculateBSizeFromBMI(height, weight);
  }

  Future<String?> getRandomBSize() {
    return BsizetipPluginPlatform.instance.getRandomBSize();
  }
}
