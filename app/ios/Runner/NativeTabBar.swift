import Flutter
import UIKit

/// Makes the native tab bar for NativeTabBar in lib/core/router/native_tab_bar.dart.
final class NativeTabBarFactory: NSObject, FlutterPlatformViewFactory {
  static let viewType = "fridgefriend/tab_bar"

  private let messenger: FlutterBinaryMessenger

  init(messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
    super.init()
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }

  func create(
    withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?
  ) -> FlutterPlatformView {
    NativeTabBarView(
      frame: frame, viewId: viewId, args: args as? [String: Any] ?? [:], messenger: messenger)
  }
}

/// The design's floating bar in UIKit: the tabs on a capsule, and the action (Add) as a round
/// button beside it, as Flutter draws the bar on other platforms, with the same icon and label
/// fonts. From iOS 26 both are Liquid Glass; earlier the capsule is frosted.
///
/// Not a UITabBar: from iOS 26 that draws its own capsule, only as wide as its tabs.
///
/// Talks to Dart over the channel "fridgefriend/tab_bar/<view id>":
/// - from Dart, "select" with the tab index;
/// - to Dart, "selected" with the index the user picked, and "action" when they tap the action.
final class NativeTabBarView: NSObject, FlutterPlatformView {
  private struct Item {
    let label: String
    let image: UIImage?

    init(_ map: [String: Any]?, iconFont: UIFont?) {
      label = map?["label"] as? String ?? ""
      image = Self.icon(map?["icon"] as? Int, font: iconFont)
    }

    /// The glyph at [codePoint], centred in a square as Flutter's Icon draws it, to tint.
    private static func icon(_ codePoint: Int?, font: UIFont?) -> UIImage? {
      guard let codePoint, let font, let scalar = Unicode.Scalar(codePoint) else { return nil }
      let glyph = NSAttributedString(string: String(Character(scalar)), attributes: [.font: font])
      let side = font.pointSize
      let size = glyph.size()
      return UIGraphicsImageRenderer(size: CGSize(width: side, height: side)).image { _ in
        glyph.draw(at: CGPoint(x: (side - size.width) / 2, y: (side - size.height) / 2))
      }.withRenderingMode(.alwaysTemplate)
    }
  }

  /// The design's sizes, as in home_shell.dart.
  private static let iconSize: CGFloat = 22
  private static let labelSize: CGFloat = 10

  /// The gap between the capsule and the round button.
  private static let gap: CGFloat = 16
  /// Space around the tabs, inside the capsule.
  private static let inset: CGFloat = 4

  private let container: Container
  private let capsule: UIVisualEffectView
  private let tabStack = UIStackView()
  private let tabButtons: [UIButton]
  private let actionButton: UIButton
  private let channel: FlutterMethodChannel
  private let labelFont: String?
  private var selected: Int

  init(frame: CGRect, viewId: Int64, args: [String: Any], messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "\(NativeTabBarFactory.viewType)/\(viewId)", binaryMessenger: messenger)
    self.channel = channel
    let iconFont = (args["iconFont"] as? String).flatMap(Self.registerFont).flatMap {
      UIFont(name: $0, size: Self.iconSize)
    }
    let tabs = (args["tabs"] as? [[String: Any]] ?? []).map { Item($0, iconFont: iconFont) }
    let action = Item(args["action"] as? [String: Any], iconFont: iconFont)
    labelFont = (args["labelFont"] as? String).flatMap(Self.registerFont)
    let tint = (args["tint"] as? Int).map { UIColor(argb: $0) } ?? .tintColor
    let onTint = (args["onTint"] as? Int).map { UIColor(argb: $0) } ?? .white
    let capsuleColor = (args["capsule"] as? Int).map { UIColor(argb: $0) } ?? .white
    let dark = args["dark"] as? Bool ?? false
    selected = args["selected"] as? Int ?? 0

    container = Container(frame: frame)
    container.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    // The app's theme, which can differ from the phone's: the glass and blur follow this.
    container.overrideUserInterfaceStyle = dark ? .dark : .light
    tabButtons = tabs.map { tab in
      var button = UIButton.Configuration.plain()
      button.title = tab.label
      button.image = tab.image
      button.imagePlacement = .top
      button.imagePadding = 2
      button.baseForegroundColor = tint
      return UIButton(configuration: button)
    }

    let tap = UIAction { _ in channel.invokeMethod("action", arguments: nil) }
    var add: UIButton.Configuration
    if #available(iOS 26.0, *) {
      capsule = UIVisualEffectView(effect: UIGlassEffect())
      capsule.cornerConfiguration = .capsule()
      add = .prominentGlass()
    } else {
      capsule = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))
      capsule.contentView.backgroundColor = capsuleColor.withAlphaComponent(0.7)
      capsule.layer.borderColor = capsuleColor.cgColor
      capsule.layer.borderWidth = 1
      capsule.clipsToBounds = true
      add = .filled()
      add.cornerStyle = .capsule
    }
    add.image = action.image
    add.baseBackgroundColor = tint
    add.baseForegroundColor = onTint
    actionButton = UIButton(configuration: add, primaryAction: tap)
    actionButton.accessibilityLabel = action.label
    super.init()

    for (index, button) in tabButtons.enumerated() {
      button.addAction(UIAction { [weak self] _ in self?.picked(index) }, for: .touchUpInside)
    }
    tabStack.axis = .horizontal
    tabStack.distribution = .fillEqually
    tabStack.spacing = 4
    tabButtons.forEach(tabStack.addArrangedSubview)
    capsule.contentView.addSubview(tabStack)
    container.addSubview(capsule)
    container.addSubview(actionButton)
    if #unavailable(iOS 26.0) {
      // On the container, as the capsule clips.
      container.layer.shadowColor = UIColor.black.cgColor
      container.layer.shadowOpacity = 0.12
      container.layer.shadowOffset = CGSize(width: 0, height: 4)
      container.layer.shadowRadius = 8
    }
    container.onLayout = { [weak self] in self?.layout() }
    showSelected()

    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "select", let index = call.arguments as? Int {
        self?.select(index)
      }
      result(nil)
    }
  }

  func view() -> UIView { container }

  /// The capsule fills the width the round button leaves, both as tall as the view.
  private func layout() {
    let bounds = container.bounds
    let side = bounds.height
    actionButton.frame = CGRect(x: bounds.maxX - side, y: 0, width: side, height: side)
    capsule.frame = CGRect(x: 0, y: 0, width: max(bounds.width - side - Self.gap, 0), height: side)
    tabStack.frame = capsule.bounds.insetBy(dx: Self.inset, dy: Self.inset)
    if #unavailable(iOS 26.0) {
      capsule.layer.cornerRadius = side / 2
    }
  }

  private func picked(_ index: Int) {
    select(index)
    channel.invokeMethod("selected", arguments: index)
  }

  private func select(_ index: Int) {
    guard tabButtons.indices.contains(index), index != selected else { return }
    selected = index
    showSelected()
  }

  /// The current tab's label is bolder, as in the design.
  private func showSelected() {
    for (index, button) in tabButtons.enumerated() {
      let current = index == selected
      let font = label(weight: current ? 800 : 500)
      button.configuration?.titleTextAttributesTransformer =
        UIConfigurationTextAttributesTransformer { attributes in
          var attributes = attributes
          attributes.font = font
          return attributes
        }
      button.accessibilityTraits = current ? [.button, .selected] : .button
    }
  }

  /// The label font at [weight], set on its variable `wght` axis as Flutter does.
  private func label(weight: CGFloat) -> UIFont {
    guard let labelFont else {
      return .systemFont(ofSize: Self.labelSize, weight: weight >= 700 ? .heavy : .medium)
    }
    let wght = 0x7767_6874
    let descriptor = UIFontDescriptor(name: labelFont, size: Self.labelSize).addingAttributes([
      UIFontDescriptor.AttributeName(rawValue: kCTFontVariationAttribute as String): [wght: weight]
    ])
    return UIFont(descriptor: descriptor, size: Self.labelSize)
  }

  /// Makes the font in Flutter's [asset] usable here, and returns its PostScript name. Registering
  /// it again, for another bar, fails harmlessly.
  private static func registerFont(asset: String) -> String? {
    let url = Bundle.main.bundleURL.appendingPathComponent(
      FlutterDartProject.lookupKey(forAsset: asset))
    guard let provider = CGDataProvider(url: url as CFURL), let font = CGFont(provider),
      let name = font.postScriptName
    else { return nil }
    CTFontManagerRegisterGraphicsFont(font, nil)
    return name as String
  }
}

/// The platform view: lays the bar out when its size changes.
private final class Container: UIView {
  var onLayout: (() -> Void)?

  override func layoutSubviews() {
    super.layoutSubviews()
    onLayout?()
  }
}

extension UIColor {
  fileprivate convenience init(argb: Int) {
    self.init(
      red: CGFloat((argb >> 16) & 0xFF) / 255,
      green: CGFloat((argb >> 8) & 0xFF) / 255,
      blue: CGFloat(argb & 0xFF) / 255,
      alpha: CGFloat((argb >> 24) & 0xFF) / 255)
  }
}
