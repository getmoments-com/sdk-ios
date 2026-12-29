# Get Moments SDK (GMSDK) Integration Guide

## Requirements

- iOS 15.0 or later
- Xcode 26.4 or later

## Installation

### Swift Package Manager

Add this repository url to your project SPM dependencies. All other dependencies will be downloaded automatically.

After the repository is fetched, add `GetMoments.bundle` to your _Copy Bundle Resources_ phase.

### CocoaPods

Add 'GetMoments' dependency into your Podfile:

```ruby
source 'https://cdn.cocoapods.org/'
# Add getmoments repository as pod source
source 'https://github.com/getmoments-com/sdk-ios.git'

# add GetMoments pod
pod 'GetMoments'
```

## Demo app

`Demo/` is a minimal SwiftUI app integrating the SDK through CocoaPods. Run `pod install` in `Demo/` and open `Demo.xcworkspace`.

## Integration steps

### Step-by-step

- Add 'GetMoments' dependency with preferred distribution method.
- Configure privacy-sensitive usage description in apps Info.plist:
  - NSPhotoLibraryUsageDescription - access to users photo gallery
  - NSCameraUsageDescription - access to camera for recording videos
  - NSMicrophoneUsageDescription - access to microphone for recording videos with audio
- Add key 'CFBundleAllowMixedLocalizations' and set value to YES. This enables the static framework to retrieve localized strings from it's bundle.
- Optional: add `$(PRODUCT_BUNDLE_IDENTIFIER).getmoments.upload.*` to 'BGTaskSchedulerPermittedIdentifiers' so uploads keep running with their progress in the system UI after the user leaves the app (iOS 26+). Without it, uploads still continue through the background URL session.
- Add 'Sign in with Apple' into app capabilities.
- Add URL Types in project configuration:
  - com.googleusercontent.apps.130734831164-48pa119m42s7c9mf2udf3gs7g29fsdfo
- Import GetMoments and create either GMApp (SwiftUI) or GMViewController (UIKit) and present the view in your App (preferable as fullscreen cover).
- Call method `GMSDK.initLibrary` to initialize the SDK after start (usually in `UIApplicationDelegate.didFinishLaunchingWithOptions`).
- That's it -> build and run the app.

### Info.plist properties

As specified in the step-by-step guide above, these fields need to be in your projects Info.plist file for GMSDK to work properly.

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to select and upload photos</string>

<key>NSCameraUsageDescription</key>
<string>We need access to your camera to record videos</string>

<key>NSMicrophoneUsageDescription</key>
<string>We need access to your microphone to record videos with audio</string>

<key>CFBundleAllowMixedLocalizations</key>
<true/>

<!-- Optional, iOS 26+: keeps uploads running with their progress in the system UI -->
<key>BGTaskSchedulerPermittedIdentifiers</key>
<array>
    <string>$(PRODUCT_BUNDLE_IDENTIFIER).getmoments.upload.*</string>
</array>
```

### URL Scheme

**This configuration is required only if your app isn't using SSO (specified below).** Add the following URL Type in your project configuration (Target > Info > URL Types):

- **Identifier:** Google OAuth
- **URL Schemes:** `com.googleusercontent.apps.130734831164-48pa119m42s7c9mf2udf3gs7g29fsdfo`

### Handle deep links

Enable deep linking into specific SDK screens:

```swift
// In your App Delegate or Scene Delegate
func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey : Any] = [:]
) -> Bool {
    GMSDK.handleDeeplink(url: url)
    return true
}
```

For SwiftUI, deep links are automatically handled by `GMView` via `.onOpenURL` and `.onContinueUserActivity`.

### Register orientation changes

Support orientation changes in the SDK:

```swift
func application(
    _ application: UIApplication,
    supportedInterfaceOrientationsFor window: UIWindow?
) -> UIInterfaceOrientationMask {
    return GMSDK.registerOrientationChanges()
}
```

### User configuration & SSO

Supply a user configuration object to GMSDK initLibrary method to identify user. It is required. Use the auto login property to use sso login and automatically authenticate the user (skipping login/registration screens).

Use `UserConfiguration` for external authentication and user identification:

```swift
let userConfig = UserConfiguration(
    userId: "user123",
    autoLogin: true,
    token: "auth-token-xyz",
    firstName: "John",
    lastName: "Doe",
    email: "john.doe@example.com"
)
```

**Properties:**

- `userId: String` (required) - Unique string identifying the user. The Get Moments backend later uses it to send push notifications (see below)
- `autoLogin: Bool` (required) - Whether the user should be automatically logged in via external login
- `token: String?` - Token for optional verification with your backend
- `firstName: String?` - User's first name
- `lastName: String?` - User's last name
- `email: String?` - User's contact email

### Push notifications

The SDK doesn't deliver push notifications itself and doesn't ask for notification permission. When a user's video recap is ready, the Get Moments backend calls your (or your app builder's) notification API with the `userId` passed above, and your app's own push setup delivers it to that user's device. Pass the same ID that API uses to find the user, and keep it stable: a different ID means the notification goes nowhere.

### SwiftUI example

Import the SDK and add the GMView to your app:

```swift
import SwiftUI
import GetMoments

@main
struct MyApp: App {
    init() {
        // Initialize the SDK
        GMSDK.initLibrary(
            appId: "your-app-id",
            userConfiguration: UserConfiguration(userId: "user123", autoLogin: true)
        )
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var showGetMoments = false

    var body: some View {
        Button("Open Get Moments") {
            showGetMoments = true
        }
        .fullScreenCover(isPresented: $showGetMoments) {
            GMView()
        }
    }
}
```

### UIKit example

Import the SDK and present the GMViewController:

```swift
import UIKit
import GetMoments

class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // Initialize the SDK
        GMSDK.initLibrary(
            appId: "your-app-id",
            userConfiguration: UserConfiguration(userId: "user123", autoLogin: true)
        )
        return true
    }
}

class ViewController: UIViewController {
    @IBAction func openGetMoments(_ sender: Any) {
        let getMomentsVC = GMViewController()
        getMomentsVC.modalPresentationStyle = .fullScreen
        present(getMomentsVC, animated: true)
    }
}
```

### Opening a specific event

Pass an event id to open the SDK directly into that event, skipping the event list:

```swift
// SwiftUI
GMView(eventId: "event-id-xyz")

// UIKit
let getMomentsVC = GMViewController(eventId: "event-id-xyz")
```

Omit the parameter or pass nil to open the SDK on the event list as usual.

## Customization (optional)

The SDK supports customization to match the client apps appearance. Use `UIConfiguration` to customize the SDK's appearance:

```swift
let uiConfig = UIConfiguration(
    colorPaletteJson: colorData,
    headerLogo: UIImage(named: "AppLogo"),
    background: UIImage(named: "AppBackground")
)
```

Parameters are:

- _colorPaletteJson: Data/NSData_ with contents of color palette JSON
- _headerLogo: UIImage_ with client logo displayed on Profile screen
- _background: UIImage_ with background (visible on all screens in the SDK)

Provided images can have both dark and light variant. The simplest way is using xcassets bundle,
where each image can natively have a light/dark image variant. Then use `UIImage(named:)` constructor.

To customize icons, you can create your own assets catalogue hosted in your app and add icons that will replaces Get Moments icons.
Get Moments is using namespaces

- icon
- image
- social

This approach offers an alternative way of defining headerLogo and background as image/gm_logo and image/gm_default.

**When these assets are not provided (e.g. you pass nil to the method parameters), default Get Moments style will be applied.**
