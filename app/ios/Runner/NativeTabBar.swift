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

/// UIKit's own tab bar, from a UITabBarController whose pages are empty and see-through, so only
/// the bar shows, over the Flutter tabs. From iOS 26 that is the floating Liquid Glass bar; the
/// action (Add) is its search-role tab, which iOS 26 shows as a separate round button. Earlier
/// iOS shows the classic bar, with the action as its last item.
///
/// Talks to Dart over the channel "fridgefriend/tab_bar/<view id>":
/// - from Dart, "select" with the tab index;
/// - to Dart, "selected" with the index the user picked, "action" when they tap the action, and
///   "height" with the height the bar needs, safe area included.
final class NativeTabBarView: NSObject, FlutterPlatformView, UITabBarControllerDelegate {
  private struct Item {
    let label: String
    let image: UIImage?

    init(_ map: [String: Any]?) {
      label = map?["label"] as? String ?? ""
      let symbol = map?["symbol"] as? String ?? ""
      image = UIImage(systemName: symbol) ?? UIImage(systemName: "circle")
    }
  }

  private let container: Container
  private let controller = UITabBarController()
  private let channel: FlutterMethodChannel
  private let tabCount: Int
  private var reportedHeight: CGFloat = 0

  init(frame: CGRect, viewId: Int64, args: [String: Any], messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "\(NativeTabBarFactory.viewType)/\(viewId)", binaryMessenger: messenger)
    let tabs = (args["tabs"] as? [[String: Any]] ?? []).map { Item($0) }
    let action = Item(args["action"] as? [String: Any])
    let selected = min(max(args["selected"] as? Int ?? 0, 0), max(tabs.count - 1, 0))
    tabCount = tabs.count
    container = Container(frame: frame)
    super.init()

    controller.delegate = self
    controller.view.backgroundColor = .clear
    if let tint = args["tint"] as? Int {
      controller.tabBar.tintColor = UIColor(argb: tint)
    }

    if #available(iOS 18.0, *) {
      var uiTabs: [UITab] = tabs.enumerated().map { index, tab in
        UITab(title: tab.label, image: tab.image, identifier: "tab\(index)") { _ in
          Self.emptyPage()
        }
      }
      let add = UISearchTab { _ in Self.emptyPage() }
      add.title = action.label
      add.image = action.image
      uiTabs.append(add)
      controller.tabs = uiTabs
      controller.selectedTab = uiTabs[selected]
    } else {
      var pages = tabs.map { tab in
        let page = Self.emptyPage()
        page.tabBarItem = UITabBarItem(title: tab.label, image: tab.image, selectedImage: nil)
        return page
      }
      let add = Self.emptyPage()
      add.tabBarItem = UITabBarItem(title: action.label, image: action.image, selectedImage: nil)
      pages.append(add)
      controller.viewControllers = pages
      controller.selectedIndex = selected
    }

    controller.view.frame = container.bounds
    controller.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    container.addSubview(controller.view)
    container.onLayout = { [weak self] in self?.reportHeight() }
    container.onWindow = { [weak self] window in self?.contain(in: window) }

    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "select", let index = call.arguments as? Int {
        self?.select(index)
      }
      result(nil)
    }
  }

  func view() -> UIView { container }

  private static func emptyPage() -> UIViewController {
    let page = UIViewController()
    page.view.backgroundColor = .clear
    return page
  }

  private func select(_ index: Int) {
    guard index >= 0, index < tabCount else { return }
    if #available(iOS 18.0, *) {
      controller.selectedTab = controller.tabs[index]
    } else {
      controller.selectedIndex = index
    }
  }

  /// Makes the tab bar controller a child of the Flutter one while on screen, so UIKit sends it
  /// the usual appearance and layout calls.
  private func contain(in window: UIWindow?) {
    if let root = window?.rootViewController {
      guard controller.parent == nil else { return }
      root.addChild(controller)
      controller.didMove(toParent: root)
    } else if controller.parent != nil {
      controller.willMove(toParent: nil)
      controller.removeFromParent()
    }
  }

  /// Tells Dart how tall the bar is, from its top to the bottom of the screen.
  private func reportHeight() {
    let height = container.bounds.maxY - controller.tabBar.frame.minY
    guard height > 0, abs(height - reportedHeight) > 0.5 else { return }
    reportedHeight = height
    channel.invokeMethod("height", arguments: Double(height))
  }

  // MARK: UITabBarControllerDelegate, iOS 18 and later

  @available(iOS 18.0, *)
  func tabBarController(
    _ tabBarController: UITabBarController, shouldSelectTab tab: UITab
  ) -> Bool {
    guard tab is UISearchTab else { return true }
    channel.invokeMethod("action", arguments: nil)
    return false
  }

  @available(iOS 18.0, *)
  func tabBarController(
    _ tabBarController: UITabBarController, didSelectTab selectedTab: UITab,
    previousTab: UITab?
  ) {
    if let index = tabBarController.tabs.firstIndex(of: selectedTab), index < tabCount {
      channel.invokeMethod("selected", arguments: index)
    }
  }

  // MARK: UITabBarControllerDelegate, before iOS 18

  func tabBarController(
    _ tabBarController: UITabBarController, shouldSelect viewController: UIViewController
  ) -> Bool {
    if #available(iOS 18.0, *) { return true }
    guard tabBarController.viewControllers?.firstIndex(of: viewController) == tabCount else {
      return true
    }
    channel.invokeMethod("action", arguments: nil)
    return false
  }

  func tabBarController(
    _ tabBarController: UITabBarController, didSelect viewController: UIViewController
  ) {
    if #available(iOS 18.0, *) { return }
    if let index = tabBarController.viewControllers?.firstIndex(of: viewController),
      index < tabCount
    {
      channel.invokeMethod("selected", arguments: index)
    }
  }
}

/// The platform view: tells the bar when it's laid out and when it joins or leaves a window.
private final class Container: UIView {
  var onLayout: (() -> Void)?
  var onWindow: ((UIWindow?) -> Void)?

  override func layoutSubviews() {
    super.layoutSubviews()
    onLayout?()
  }

  override func didMoveToWindow() {
    super.didMoveToWindow()
    onWindow?(window)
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
