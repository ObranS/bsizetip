import Flutter
import UIKit
import bsizetip

public class BSizeTipPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "bsizetip_plugin", binaryMessenger: registrar.messenger())
    let instance = BSizeTipPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "calculateBSizeFromBMI":
      handleCalculateBSizeFromBMI(call: call, result: result)
    case "getRandomBSize":
      handleGetRandomBSize(result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
  
  private func handleCalculateBSizeFromBMI(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let arguments = call.arguments as? [String: Any],
          let height = arguments["height"] as? Int,
          let weight = arguments["weight"] as? Int else {
      result(FlutterError(code: "INVALID_ARGUMENTS", 
                         message: "Height and weight must be provided as integers", 
                         details: nil))
      return
    }
    
    let bodyParam = BBodyParam(height: height, weight: weight)
    let bSizeTip = BSizeTip()
    let size = bSizeTip.calculateByBMI(bodySize: bodyParam)
    result(bSizeToString(size))
  }
  
  private func handleGetRandomBSize(result: @escaping FlutterResult) {
    let bSizeTip = BSizeTip()
    let size = bSizeTip.random()
    result(bSizeToString(size))
  }
  
  private func bSizeToString(_ size: BSize) -> String {
    switch size {
    case .S:
      return "S"
    case .M:
      return "M"
    case .L:
      return "L"
    case .XL:
      return "XL"
    case .XXL:
      return "XXL"
    }
  }
}
