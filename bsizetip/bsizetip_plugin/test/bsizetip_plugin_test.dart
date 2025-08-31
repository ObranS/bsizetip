import 'package:flutter_test/flutter_test.dart';
import 'package:bsizetip_plugin/bsizetip_plugin.dart';
import 'package:bsizetip_plugin/bsizetip_plugin_platform_interface.dart';
import 'package:bsizetip_plugin/bsizetip_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockBSizeTipPluginPlatform
    with MockPlatformInterfaceMixin
    implements BSizeTipPluginPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final BSizeTipPluginPlatform initialPlatform =
      BSizeTipPluginPlatform.instance;

  test('$MethodChannelBSizeTipPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelBSizeTipPlugin>());
  });

  test('getPlatformVersion', () async {
    BSizeTipPlugin bsizetipPlugin = BSizeTipPlugin();
    MockBSizeTipPluginPlatform fakePlatform = MockBSizeTipPluginPlatform();
    BSizeTipPluginPlatform.instance = fakePlatform;

    expect(await bsizetipPlugin.getPlatformVersion(), '42');
  });
}
