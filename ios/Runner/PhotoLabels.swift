import Flutter
import Vision

/// Names what is in a photo with Apple's Vision, on the phone itself. It is a
/// part of iOS, so it adds nothing to the app.
enum PhotoLabels {
  /// The app decides itself how sure is sure enough (food_labels.dart).
  private static let leastSure: Float = 0.1

  /// The same name as in lib/features/own_recipes/data/food_check.dart.
  static func register(_ messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "nush/photo_labels", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "label",
        let photo = (call.arguments as? FlutterStandardTypedData)?.data
      else {
        result(FlutterMethodNotImplemented)
        return
      }

      DispatchQueue.global(qos: .userInitiated).async {
        let labels = labels(in: photo)
        DispatchQueue.main.async { result(labels) }
      }
    }
  }

  /// Gives nil when Vision can't tell. It always answers with every name it
  /// knows, so without "food" among them its answer is of no use to us.
  private static func labels(in photo: Data) -> [String: Double]? {
    let request = VNClassifyImageRequest()
    try? VNImageRequestHandler(data: photo).perform([request])
    guard let found = request.results, found.contains(where: { $0.identifier == "food" })
    else { return nil }

    let sure = found.filter { $0.confidence >= leastSure }
    return Dictionary(
      sure.map { ($0.identifier, Double($0.confidence)) },
      uniquingKeysWith: { first, _ in first }
    )
  }
}
