import 'package:flutter_test/flutter_test.dart';
import 'package:bsizetip_plugin/bsizetip_plugin.dart';
import 'package:bsizetip_plugin/bsizetip_plugin_platform_interface.dart';
import 'package:bsizetip_plugin/bsizetip_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockBsizetipPluginPlatform
    with MockPlatformInterfaceMixin
    implements BsizetipPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final BsizetipPluginPlatform initialPlatform = BsizetipPluginPlatform.instance;

  test('$MethodChannelBsizetipPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelBsizetipPlugin>());
  });

  test('getPlatformVersion', () async {
    BsizetipPlugin bsizetipPlugin = BsizetipPlugin();
    MockBsizetipPluginPlatform fakePlatform = MockBsizetipPluginPlatform();
    BsizetipPluginPlatform.instance = fakePlatform;

    expect(await bsizetipPlugin.getPlatformVersion(), '42');
  });
}
