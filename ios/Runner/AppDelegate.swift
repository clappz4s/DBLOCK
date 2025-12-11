import UIKit
import Flutter
import GoogleMaps  // << Add this

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // Provide your iOS Google Maps API key here
    GMSServices.provideAPIKey("AIzaSyCx2rGeavtvXwi3EJ1_re4WHiumIE6Q-_c") // << Replace with your key

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}