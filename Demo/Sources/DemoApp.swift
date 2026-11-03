import GetMoments
import SwiftUI

@main
struct DemoApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    private let log = DemoLog()

    init() {
        SdkLauncher.initialize(
            appId: DemoConfig.appId,
            user: DemoUser(userId: DemoConfig.standardLoginUser, autoLogin: false),
        )
    }

    var body: some Scene {
        WindowGroup {
            DemoScreen(log: log)
                .onOpenURL { SdkLauncher.handleDeeplink($0) }
        }
    }
}

final class AppDelegate: NSObject, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        GMSDK.registerOrientationChanges()
    }
}
