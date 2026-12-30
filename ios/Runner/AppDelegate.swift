import Flutter
import UIKit
import WidgetKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    FlutterMethodChannel(
      name: "com.wyrobowa.flowdo/widget",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    ).setMethodCallHandler { call, result in
      guard call.method == "update", let json = call.arguments as? String else {
        return result(FlutterMethodNotImplemented)
      }
      result(Self.updateWidget(json))
    }
  }

  /// Leaves what the widget should show where the widget can read it.
  private static func updateWidget(_ json: String) -> FlutterError? {
    let group = "group.com.wyrobowa.flowdo"
    guard
      let folder = FileManager.default.containerURL(
        forSecurityApplicationGroupIdentifier: group)
    else {
      return FlutterError(code: "no_group", message: "No access to \(group)", details: nil)
    }
    do {
      // Readable while the phone is locked, when a phase can end too.
      try Data(json.utf8).write(
        to: folder.appendingPathComponent("widget.json"),
        options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
    } catch {
      return FlutterError(code: "write", message: error.localizedDescription, details: nil)
    }
    WidgetCenter.shared.reloadAllTimelines()
    return nil
  }
}
