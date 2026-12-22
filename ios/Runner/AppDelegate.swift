import Flutter
import UIKit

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

    let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "AcadeMateClock")
    if let messenger = registrar?.messenger() {
      let channel = FlutterMethodChannel(name: "com.academate/clock", binaryMessenger: messenger)
      channel.setMethodCallHandler { call, result in
        if call.method == "elapsedRealtimeMs" {
          result(Int64(ProcessInfo.processInfo.systemUptime * 1000))
        } else {
          result(FlutterMethodNotImplemented)
        }
      }
    }
  }
}
