import UIKit
import Flutter
import Firebase

@main
@objc class AppDelegate: FlutterAppDelegate {
//  var blurEffectView: UIVisualEffectView?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GeneratedPluginRegistrant.register(with: self)

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
   // Apply blur effect when the app goes into the background (app switching)
//    override func applicationWillResignActive(_ application: UIApplication) {
//      super.applicationWillResignActive(application)
//
//      // Apply the blur effect to the window
//      applyBlurEffect()
//    }

    // Remove the blur effect when the app becomes active again (returns from background)
//    override func applicationDidBecomeActive(_ application: UIApplication) {
//      super.applicationDidBecomeActive(application)
//
//      // Remove the blur effect when the app is in the foreground
//      removeBlurEffect()
//    }

    // MARK: - Blur Effect Methods

//    private func applyBlurEffect() {
//      // Create and configure the blur effect view
//      guard let window = self.window else { return }
//
//      let blurEffect = UIBlurEffect(style: .light) // You can change the style as needed
//      blurEffectView = UIVisualEffectView(effect: blurEffect)
//
//      // Set the frame to cover the entire window
//      blurEffectView?.frame = window.bounds
//      blurEffectView?.autoresizingMask = [.flexibleWidth, .flexibleHeight]
//
//      // Add the blur effect view to the window
//      if let blurEffectView = blurEffectView {
//        window.addSubview(blurEffectView)
//      }
//    }

//    private func removeBlurEffect() {
//      // Remove the blur effect view when the app comes to the foreground
//      blurEffectView?.removeFromSuperview()
//    }

}