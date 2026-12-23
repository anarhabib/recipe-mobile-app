import AudioToolbox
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
    registerTimerAlarm(engineBridge.applicationRegistrar.messenger())
    StoryShare.register(engineBridge.applicationRegistrar.messenger())
    PhotoLabels.register(engineBridge.applicationRegistrar.messenger())
  }

  /// The same name as in lib/features/cooking/data/timer_alarm.dart.
  private func registerTimerAlarm(_ messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "nush/timer_alarm", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "ring" else {
        result(FlutterMethodNotImplemented)
        return
      }

      // A short system alert sound. The phone also vibrates if it is set to.
      AudioServicesPlayAlertSound(SystemSoundID(1005))
      result(nil)
    }
  }
}
