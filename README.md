## Integration
- Add 'GetMoments' dependency into your podfile.
- Configure privacy-sensitive usage description in apps Info.plist:
    - NSPhotoLibraryUsageDescription - access to users photo gallery
    - NSCameraUsageDescription - access to camera for recording videos
    - NSMicrophoneUsageDescription - access to microphone for recording videos with audio
- Add key 'CFBundleAllowMixedLocalizations' and set value to YES. This enables the static framework to retrieve localized strings from it's bundle.
- Add 'Sign in with Apple' into app capabilities.
- Add URL Types in project configuration:
    - com.googleusercontent.apps.130734831164-48pa119m42s7c9mf2udf3gs7g29fsdfo
- Import GetMoments and create either GMApp (SwiftUI) or GMViewController (UIKit) and present the view in your App (preferable as fullscreen cover).
- Call method `GMSDK.initLibrary` to initialize the SDK after start (usually in `UIApplicationDelegate.didFinishLaunchingWithOptions`). 
- That's it -> build and run the app.

## Customization (optional)
The SDK supports customization to match the client apps appearance.
To do this, pass any of the following data to the SDK init method (`GMSDK.initLibrary`).
Parameters are:
- *colorPaletteJson: Data/NSData* with contents of color palette JSON
- *headerLogo: UIImage* with client logo displayed on Profile screen
- *background: UIImage* with background (visible on all screens in the SDK)

Provided images can have both dark and light variant. The simplest way is using xcassets bundle,
where each image can natively have a light/dark image variant. Then use `UIImage(named:)` constructor.

To customize icons, you can create your own assets catalogue hosted in your app and add icons that will replaces Get Moments icons.
Get Moments is using namespaces
* icon
* image
* social

This approach offers an alternative way of defining headerLogo and background as image/gm_logo and image/gm_default.

**When these assets are not provided (e.g. you pass nil to the method parameters), default Get Moments style will be applied.**
