- Add the attached GetMoments.xcframework to your app target 'Frameworks and Libraries' section (setting to do not embed).
- Add GetMoments.bundle to 'Cope Bundle Resources' phase of project (name must stay the same).
- Add necessary dependencies (specified in podspec) to your Podfile.

- Import GetMoments and create either GMApp (in SwiftUI) or GMViewController and present the view in your App (preferable as fullscreen cover).
- That should be it -> build.
