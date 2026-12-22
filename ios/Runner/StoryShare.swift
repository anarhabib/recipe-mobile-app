import Flutter
import Photos
import UIKit

/// Sends a story card (a PNG) to Instagram, or saves it in the phone's photos.
enum StoryShare {
  /// The same name as in lib/features/stories/data/phone_story_sharer.dart.
  static func register(_ messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "nush/story_share", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      let arguments = call.arguments as? [String: Any]
      guard let picture = (arguments?["picture"] as? FlutterStandardTypedData)?.data else {
        result(FlutterMethodNotImplemented)
        return
      }

      switch call.method {
      case "instagram":
        let sticker = (arguments?["sticker"] as? FlutterStandardTypedData)?.data
        let appId = arguments?["appId"] as? String ?? ""
        openInstagram(picture, sticker: sticker, appId: appId, result: result)
      case "save":
        save(picture, result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// Gives false when Instagram isn't installed.
  private static func openInstagram(
    _ picture: Data, sticker: Data?, appId: String, result: @escaping FlutterResult
  ) {
    guard let url = URL(string: "instagram-stories://share?source_application=\(appId)"),
      UIApplication.shared.canOpenURL(url)
    else {
      result(false)
      return
    }

    // Instagram reads the pictures from the pasteboard. They are gone after 5 minutes.
    var pictures: [String: Any] = ["com.instagram.sharedSticker.backgroundImage": picture]
    if let sticker { pictures["com.instagram.sharedSticker.stickerImage"] = sticker }
    UIPasteboard.general.setItems(
      [pictures],
      options: [.expirationDate: Date().addingTimeInterval(300)]
    )
    UIApplication.shared.open(url, options: [:]) { opened in result(opened) }
  }

  /// iOS asks the user the first time. Gives false when they say no.
  private static func save(_ picture: Data, result: @escaping FlutterResult) {
    PHPhotoLibrary.requestAuthorization(for: .addOnly) { status in
      guard status == .authorized || status == .limited else {
        DispatchQueue.main.async { result(false) }
        return
      }

      PHPhotoLibrary.shared().performChanges {
        PHAssetCreationRequest.forAsset().addResource(with: .photo, data: picture, options: nil)
      } completionHandler: { saved, _ in
        DispatchQueue.main.async { result(saved) }
      }
    }
  }
}
