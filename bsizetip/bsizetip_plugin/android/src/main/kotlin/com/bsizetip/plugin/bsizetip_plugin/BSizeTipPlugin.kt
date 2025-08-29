package com.bsizetip.plugin.bsizetip_plugin

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import com.bsizetip.BSizeTip
import com.bsizetip.BBodyParam
import com.bsizetip.BSize

/** BSizeTipPlugin */
class BSizeTipPlugin: FlutterPlugin, MethodCallHandler {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private lateinit var channel : MethodChannel

  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "bsizetip_plugin")
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
      "getPlatformVersion" -> {
        result.success("Android ${android.os.Build.VERSION.RELEASE}")
      }
      "calculateBSizeFromBMI" -> {
        handleCalculateBSizeFromBMI(call, result)
      }
      "getRandomBSize" -> {
        handleGetRandomBSize(result)
      }
      else -> {
        result.notImplemented()
      }
    }
  }

  private fun handleCalculateBSizeFromBMI(call: MethodCall, result: Result) {
    try {
      val arguments = call.arguments as? Map<String, Any>
      val height = arguments?.get("height") as? Int
      val weight = arguments?.get("weight") as? Int

      if (height == null || weight == null) {
        result.error("INVALID_ARGUMENTS", "Height and weight must be provided as integers", null)
        return
      }

      val bodyParam = BBodyParam(height, weight)
      val bSizeTip = BSizeTip()
      val size = bSizeTip.calculateByBMI(bodyParam)
      result.success(bSizeToString(size))
    } catch (e: Exception) {
      result.error("CALCULATION_ERROR", "Failed to calculate body size: ${e.message}", null)
    }
  }

  private fun handleGetRandomBSize(result: Result) {
    try {
      val bSizeTip = BSizeTip()
      val size = bSizeTip.random()
      result.success(bSizeToString(size))
    } catch (e: Exception) {
      result.error("RANDOM_ERROR", "Failed to get random body size: ${e.message}", null)
    }
  }

  private fun bSizeToString(size: BSize): String {
    return when (size) {
      BSize.S -> "S"
      BSize.M -> "M"
      BSize.L -> "L"
      BSize.XL -> "XL"
      BSize.XXL -> "XXL"
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }
}
