import Flutter
import UIKit

/// Unproven iOS embed. This view does not load LibGodot.
/// Do not replace the Flutter "iOS embed not proven" panel until one scene
/// runs on a device.
final class GodotEmbedSpikeFactory: NSObject, FlutterPlatformViewFactory {
  func create(
    withFrame frame: CGRect,
    viewIdentifier viewId: Int64,
    arguments args: Any?
  ) -> FlutterPlatformView {
    GodotEmbedSpikeView(frame: frame)
  }
}

final class GodotEmbedSpikeView: NSObject, FlutterPlatformView {
  private let root: UIView

  init(frame: CGRect) {
    root = UIView(frame: frame)
    super.init()
    root.backgroundColor = .systemBackground
    let label = UILabel(frame: root.bounds)
    label.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    label.textAlignment = .center
    label.numberOfLines = 0
    label.text = "iOS embed not proven"
    root.addSubview(label)
  }

  func view() -> UIView {
    root
  }
}
