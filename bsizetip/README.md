# BSizeTip Sample App

This is a sample Flutter application demonstrating the BSizeTip SDK for size recommendation based on BMI calculation.

## Features

The app implements the Sample UI specified in task.md:

### Main Screen
- **Height Input**: Text field for entering height in centimeters (cm)
- **Weight Input**: Text field for entering weight in kilograms (kg)  
- **Get Size Recommendation Button**: Triggers the size calculation
- **Input Validation**: Ensures valid height (1-300 cm) and weight (1-500 kg)
- **Loading State**: Shows loading indicator during calculation

### Result Dialog
- **Size Display**: Shows the recommended size (S, M, L, XL, XXL)
- **Explanation Text**: "Based on your info, this size is recommended"
- **OK Button**: Dismisses the dialog

## BMI-Based Size Mapping

The size recommendation is based on BMI calculation using the formula:
```
BMI = weight (kg) / (height (m))²
```

Size mapping:
- **S**: BMI < 18.5 (Underweight)
- **M**: BMI 18.5-24.9 (Normal weight)
- **L**: BMI 25.0-29.9 (Overweight)  
- **XL**: BMI ≥ 30.0 (Obese)
- **XXL**: Reserved for future use

## How to Run

1. Ensure Flutter is installed and configured
2. Navigate to the project directory:
   ```bash
   cd /Users/olegs/Documents/tmp/bsizetip/bsizetip
   ```
3. Get dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

- `lib/main.dart` - Main application with Sample UI implementation
- `bsizetip_plugin/` - Native SDK plugin for size calculation
- `pubspec.yaml` - Project dependencies including local plugin

## SDK Integration

The app uses the BSizeTip plugin for size calculation:

```dart
final _bsizetipPlugin = BSizeTipPlugin();

// Calculate size based on BMI
final recommendedSize = await _bsizetipPlugin.calculateBSizeFromBMI(height, weight);

// Get random size recommendation
final randomSize = await _bsizetipPlugin.getRandomBSize();
```

## Error Handling

- Input validation prevents invalid height/weight values
- Error messages shown via SnackBar for API failures
- Graceful handling of null responses from the plugin

## UI Components

- **Material Design 3** styling
- **Form validation** with proper error messages
- **Loading states** with CircularProgressIndicator
- **Card-based layout** for better visual organization
- **Dialog-based results** matching the specified UI design

The implementation faithfully recreates the Sample UI specified in the task requirements while providing a modern, user-friendly Flutter interface.
