import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var storePriceChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    guard let registrar = engineBridge.pluginRegistry.registrar(
      forPlugin: "MyFinStorePrices"
    ) else {
      return
    }
    let channel = FlutterMethodChannel(
      name: "com.mobile.myfin/store_prices",
      binaryMessenger: registrar.messenger()
    )
    storePriceChannel = channel
    channel.setMethodCallHandler { call, result in
      guard call.method == "getLocalizedPrices",
            let arguments = call.arguments as? [String: Any],
            let productIds = arguments["productIds"] as? [String] else {
        result(FlutterMethodNotImplemented)
        return
      }

      guard #available(iOS 15.0, *) else {
        result([String: String]())
        return
      }

      Task {
        do {
          let products = try await Product.products(for: productIds)
          let prices = Dictionary(uniqueKeysWithValues: products.map {
            (
              $0.id,
              [
                "displayPrice": $0.displayPrice,
                "currencyCode": $0.priceFormatStyle.currencyCode,
              ]
            )
          })
          DispatchQueue.main.async {
            result(prices)
          }
        } catch {
          DispatchQueue.main.async {
            result(
              FlutterError(
                code: "store_price_unavailable",
                message: error.localizedDescription,
                details: nil
              )
            )
          }
        }
      }
    }
  }
}
