import Flutter
import SwiftGodot
import SwiftGodotKit
import SwiftUI
import UIKit

/// The iOS playfield: one Godot instance for the life of the app.
///
/// Speaks the same channels as the Android `flutter_godot` plugin, so the Dart
/// side and `contracts/bridge.md` are identical on both platforms.
final class GodotEmbed: NSObject, FlutterPlatformViewFactory, FlutterStreamHandler {
  static let viewType = "godot-player"

  private let app: GodotApp
  private var container: UIView?
  private var hosting: UIViewController?
  private var bridge: Node?
  private var listener: Callable?
  private var sink: FlutterEventSink?

  init(packPath: String) {
    let url = URL(fileURLWithPath: packPath)
    app = GodotApp(
      packFile: url.lastPathComponent,
      godotPackPath: url.deletingLastPathComponent().path
    )
    super.init()
  }

  static func register(with registrar: FlutterPluginRegistrar) {
    let key = registrar.lookupKey(forAsset: "assets/godot/game.pck")
    let embed = GodotEmbed(packPath: Bundle.main.bundlePath + "/" + key)
    registrar.register(embed, withId: viewType)
    let methods = FlutterMethodChannel(
      name: "flutter_godot_method", binaryMessenger: registrar.messenger())
    methods.setMethodCallHandler { call, result in embed.handle(call, result) }
    let events = FlutterEventChannel(
      name: "flutter_godot_event", binaryMessenger: registrar.messenger())
    events.setStreamHandler(embed)
  }

  // MARK: View

  func create(
    withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
  ) -> FlutterPlatformView {
    if let container { return GodotEmbedView(container) }
    let root = GodotAppView(onReady: { [weak self] _ in self?.connect() })
      .ignoresSafeArea()
      .environment(\.godotApp, app)
    let hosting = UIHostingController(rootView: root)
    let container = UIView(frame: frame)
    hosting.view.frame = container.bounds
    hosting.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    container.addSubview(hosting.view)
    self.hosting = hosting
    self.container = container
    return GodotEmbedView(container)
  }

  // MARK: Bridge

  private func handle(_ call: FlutterMethodCall, _ result: FlutterResult) {
    guard call.method == "sendData2Godot" else {
      result(FlutterMethodNotImplemented)
      return
    }
    connect()
    guard let bridge,
      let data = (call.arguments as? [String: Any])?["data"] as? String
    else {
      // Dart resends start_level until Godot answers.
      result(FlutterError(code: "NOT_READY", message: "Godot is not running", details: nil))
      return
    }
    _ = bridge.call(method: "handle_command", Variant(data))
    result(true)
  }

  private func connect() {
    guard bridge == nil,
      let tree = Engine.getMainLoop() as? SceneTree,
      let node = tree.root?.getNodeOrNull(path: NodePath("GodotBridge"))
    else { return }
    let listener = Callable { [weak self] (payload: String) in
      DispatchQueue.main.async {
        self?.sink?(["type": "takeString", "data": payload])
      }
    }
    guard node.connect(signal: "event_emitted", callable: listener) == .ok else { return }
    self.listener = listener
    bridge = node
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink)
    -> FlutterError?
  {
    sink = events
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    sink = nil
    return nil
  }
}

private final class GodotEmbedView: NSObject, FlutterPlatformView {
  private let container: UIView

  init(_ container: UIView) { self.container = container }

  func view() -> UIView { container }
}
