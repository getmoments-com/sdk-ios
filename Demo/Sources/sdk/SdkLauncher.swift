import GetMoments
import SwiftUI

@MainActor
enum SdkLauncher {

    static func initialize(appId: String, user: DemoUser) {
        GMSDK.initLibrary(appId: appId, userConfiguration: user.configuration)
    }

    static func update(appId: String? = nil, user: DemoUser? = nil) {
        GMSDK.update(appId: appId, userConfiguration: user?.configuration)
    }

    static func update(colorScheme: ColorScheme?) {
        GMSDK.update(uiConfiguration: UIConfiguration(colorScheme: colorScheme))
    }

    @discardableResult
    static func handleDeeplink(_ url: URL) -> Bool {
        GMSDK.handleDeeplink(url: url)
    }
}

struct DemoUser {

    let userId: String
    let autoLogin: Bool
    var token: String?
    var firstName: String?
    var lastName: String?
    var email: String?

    var configuration: UserConfiguration {
        UserConfiguration(
            userId: userId,
            autoLogin: autoLogin,
            token: token,
            firstName: firstName,
            lastName: lastName,
            email: email,
        )
    }
}
