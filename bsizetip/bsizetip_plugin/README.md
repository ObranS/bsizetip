# BSizeTip Plugin

A Flutter plugin for size recommendation based on BMI calculation. This lightweight SDK helps users find their ideal clothing size by analyzing their height and weight measurements.

## Features

- **BMI-based Size Calculation**: Recommends clothing sizes (S, M, L, XL, XXL) based on Body Mass Index
- **Random Size Generation**: Provides random size recommendations for testing purposes
- **Cross-platform Support**: Works on both iOS and Android
- **Native Performance**: Uses platform-specific native implementations
- **Simple API**: Easy-to-use Flutter interface

## Installation

Add this plugin to your Flutter project's `pubspec.yaml` file:

```yaml
dependencies:
  bsizetip_plugin:
    path: ./path/to/bsizetip_plugin  # For local development
    # git:
    #   url: https://github.com/your-repo/bsizetip_plugin.git  # For Git repository
```

Then run:
```bash
flutter pub get
```

## Platform Setup

### iOS Setup

No additional setup required. The iOS native module is automatically configured.

### Android Setup

No additional setup required. The Android native module is automatically configured.

## Usage

### Import the Plugin

```dart
import 'package:bsizetip_plugin/bsizetip_plugin.dart';
```

### Initialize the Plugin

```dart
final _bsizetipPlugin = BSizeTipPlugin();
```

## API Reference

### calculateBSizeFromBMI

Calculate size recommendation based on height and weight using BMI formula.

```dart
Future<String?> calculateBSizeFromBMI(int height, int weight)
```

**Parameters:**
- `height` (int): Height in centimeters
- `weight` (int): Weight in kilograms

**Returns:**
- `Future<String?>`: Recommended size (S, M, L, XL, XXL) or null if error

**BMI Calculation:**
```
BMI = weight (kg) / (height (m))²
```

**Size Mapping:**
- **S**: BMI < 18.5 (Underweight)
- **M**: BMI 18.5-24.9 (Normal weight)  
- **L**: BMI 25.0-29.9 (Overweight)
- **XL**: BMI ≥ 30.0 (Obese)

**Example:**
```dart
try {
  final size = await _bsizetipPlugin.calculateBSizeFromBMI(175, 70);
  print('Recommended size: $size'); // Output: "M"
} catch (e) {
  print('Error: $e');
}
```

### getRandomBSize

Generate a random size recommendation for testing purposes.

```dart
Future<String?> getRandomBSize()
```

**Returns:**
- `Future<String?>`: Random size (S, M, L, XL, XXL) or null if error

**Example:**
```dart
try {
  final randomSize = await _bsizetipPlugin.getRandomBSize();
  print('Random size: $randomSize'); // Output: "L" (random)
} catch (e) {
  print('Error: $e');
}
```

### getPlatformVersion

Get the current platform version (for debugging purposes).

```dart
Future<String?> getPlatformVersion()
```

**Returns:**
- `Future<String?>`: Platform version string

**Example:**
```dart
final version = await _bsizetipPlugin.getPlatformVersion();
print('Platform version: $version');
```

## Complete Usage Example

Here's a complete example of integrating the BSizeTip plugin in a Flutter app:

```dart
import 'package:flutter/material.dart';
import 'package:bsizetip_plugin/bsizetip_plugin.dart';

class SizeRecommendationWidget extends StatefulWidget {
  @override
  _SizeRecommendationWidgetState createState() => _SizeRecommendationWidgetState();
}

class _SizeRecommendationWidgetState extends State<SizeRecommendationWidget> {
  final _plugin = BSizeTipPlugin();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  String? _recommendedSize;
  bool _isLoading = false;

  Future<void> _calculateSize() async {
    if (_heightController.text.isEmpty || _weightController.text.isEmpty) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final height = int.parse(_heightController.text);
      final weight = int.parse(_weightController.text);
      
      final size = await _plugin.calculateBSizeFromBMI(height, weight);
      
      setState(() {
        _recommendedSize = size;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _getRandomSize() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final size = await _plugin.getRandomBSize();
      setState(() {
        _recommendedSize = size;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _heightController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Height (cm)',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _weightController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Weight (kg)',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _calculateSize,
                  child: Text('Calculate Size'),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _getRandomSize,
                  child: Text('Random Size'),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          if (_isLoading)
            CircularProgressIndicator()
          else if (_recommendedSize != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Recommended Size',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: 8),
                    Text(
                      _recommendedSize!,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }
}
```

## Error Handling

The plugin methods return `null` in case of errors. Always handle null responses:

```dart
final size = await _plugin.calculateBSizeFromBMI(height, weight);
if (size != null) {
  // Use the size
  print('Size: $size');
} else {
  // Handle error
  print('Failed to calculate size');
}
```

For better error handling, wrap calls in try-catch blocks:

```dart
try {
  final size = await _plugin.calculateBSizeFromBMI(height, weight);
  // Handle success
} catch (e) {
  // Handle specific errors
  print('Error calculating size: $e');
}
```

## Validation Guidelines

### Height Validation
- **Range**: 1-300 cm
- **Type**: Integer
- **Example**: 175 cm

### Weight Validation  
- **Range**: 1-500 kg
- **Type**: Integer
- **Example**: 70 kg

## Native Implementation Details

### iOS
- **Language**: Swift
- **Location**: `ios/Classes/BSizeTipPlugin.swift`
- **Native Library**: `bsizetip_ios/bsizetip`

### Android  
- **Language**: Kotlin
- **Location**: `android/src/main/kotlin/com/bsizetip/plugin/bsizetip_plugin/BSizeTipPlugin.kt`
- **Native Library**: Links to iOS implementation via method channels

## Testing

Run the example app to test the plugin:

```bash
cd example
flutter run
```

The example app includes:
- Input fields for height and weight
- Calculate size button
- Random size generation
- Platform version display
- Error handling demonstrations

## Development

### Building for iOS

```bash
cd example/ios
pod install
open Runner.xcworkspace
```

### Building for Android

```bash
cd example/android
./gradlew build
```

## Troubleshooting

### Common Issues

1. **Plugin not found**: Ensure `flutter pub get` was run after adding the dependency
2. **iOS build errors**: Run `pod install` in the `ios` directory
3. **Null responses**: Check internet connection and ensure valid input parameters
4. **Platform version issues**: Verify minimum iOS 11.0 or Android API level 16

### Debug Information

Use `getPlatformVersion()` to verify the plugin is working:

```dart
final version = await _plugin.getPlatformVersion();
print('Plugin working on: $version');
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
- Create an issue in the repository
- Check the example app for usage patterns
- Review the native implementation for platform-specific details

