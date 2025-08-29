import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:bsizetip_plugin/bsizetip_plugin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _platformVersion = 'Unknown';
  String _bmiResult = 'Not calculated';
  String _randomResult = 'Not generated';
  final _bsizetipPlugin = BsizetipPlugin();

  @override
  void initState() {
    super.initState();
    initPlatformState();
    testBSizeTipMethods();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    String platformVersion;
    // Platform messages may fail, so we use a try/catch PlatformException.
    // We also handle the message potentially returning null.
    try {
      platformVersion =
          await _bsizetipPlugin.getPlatformVersion() ?? 'Unknown platform version';
    } on PlatformException {
      platformVersion = 'Failed to get platform version.';
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) return;

    setState(() {
      _platformVersion = platformVersion;
    });
  }

  // Test BSizeTip methods with debug prints
  Future<void> testBSizeTipMethods() async {
    print('=== BSizeTip Flutter Debug Test ===');
    
    // Test calculateBSizeFromBMI
    try {
      print('Testing calculateBSizeFromBMI with height=175, weight=70');
      final bmiResult = await _bsizetipPlugin.calculateBSizeFromBMI(175, 70);
      print('BMI Result: $bmiResult');
      
      if (!mounted) return;
      setState(() {
        _bmiResult = 'Height: 175cm, Weight: 70kg → Size: ${bmiResult ?? 'Error'}';
      });
    } on PlatformException catch (e) {
      print('BMI Calculation Error: ${e.message}');
      setState(() {
        _bmiResult = 'Error: ${e.message}';
      });
    }

    // Test getRandomBSize
    try {
      print('Testing getRandomBSize');
      final randomResult = await _bsizetipPlugin.getRandomBSize();
      print('Random Result: $randomResult');
      
      if (!mounted) return;
      setState(() {
        _randomResult = 'Random Size: ${randomResult ?? 'Error'}';
      });
    } on PlatformException catch (e) {
      print('Random Size Error: ${e.message}');
      setState(() {
        _randomResult = 'Error: ${e.message}';
      });
    }

    // Test multiple calculations for debugging
    print('\n--- Multiple BMI Test Cases ---');
    final testCases = [
      {'height': 160, 'weight': 50}, // Should be S
      {'height': 170, 'weight': 65}, // Should be M
      {'height': 180, 'weight': 85}, // Should be L
      {'height': 165, 'weight': 95}, // Should be XL
    ];

    for (final testCase in testCases) {
      try {
        final result = await _bsizetipPlugin.calculateBSizeFromBMI(
          testCase['height']!,
          testCase['weight']!,
        );
        print('H:${testCase['height']}cm W:${testCase['weight']}kg → $result');
      } catch (e) {
        print('Test case error: $e');
      }
    }

    // Test random generation multiple times
    print('\n--- Multiple Random Tests ---');
    for (int i = 0; i < 5; i++) {
      try {
        final result = await _bsizetipPlugin.getRandomBSize();
        print('Random $i: $result');
      } catch (e) {
        print('Random test $i error: $e');
      }
    }

    print('=== Debug Test Complete ===');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('BSizeTip Plugin Example'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Platform:',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('$_platformVersion\n'),
              
              Text(
                'BMI Calculation:',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('$_bmiResult\n'),
              
              Text(
                'Random Size:',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('$_randomResult\n'),
              
              const SizedBox(height: 20),
              
              ElevatedButton(
                onPressed: () async {
                  print('Manual test button pressed');
                  await testBSizeTipMethods();
                },
                child: const Text('Run Tests Again'),
              ),
              
              const SizedBox(height: 10),
              
              ElevatedButton(
                onPressed: () async {
                  print('Testing specific BMI: 180cm, 75kg');
                  try {
                    final result = await _bsizetipPlugin.calculateBSizeFromBMI(180, 75);
                    print('Result: $result');
                    setState(() {
                      _bmiResult = 'Test: 180cm, 75kg → Size: ${result ?? 'Error'}';
                    });
                  } catch (e) {
                    print('Error: $e');
                    setState(() {
                      _bmiResult = 'Test Error: $e';
                    });
                  }
                },
                child: const Text('Test 180cm, 75kg'),
              ),
              
              const SizedBox(height: 10),
              
              ElevatedButton(
                onPressed: () async {
                  print('Getting new random size');
                  try {
                    final result = await _bsizetipPlugin.getRandomBSize();
                    print('Random result: $result');
                    setState(() {
                      _randomResult = 'New Random: ${result ?? 'Error'}';
                    });
                  } catch (e) {
                    print('Random error: $e');
                    setState(() {
                      _randomResult = 'Random Error: $e';
                    });
                  }
                },
                child: const Text('Get New Random Size'),
              ),
              
              const Expanded(
                child: SizedBox(),
              ),
              
              const Text(
                'Check debugger console for detailed logs',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
