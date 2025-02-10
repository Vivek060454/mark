import UIKit
import Flutter
import Firebase

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GeneratedPluginRegistrant.register(with: self)
   //below code to prevent screenshots
        if let window = self.window {
            window.isSecure = true
        }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
