# EmberGuide for iPhone

Open EmberGuide.xcodeproj in Xcode, select EmberGuide and choose an iPhone simulator. Press Command-R. Run `swift test --package-path Core` here for the package tests.

Build the interface entirely in native SwiftUI with Swift data and storage. Match the Ruby app’s appearance and behavior using native views, controls and charts. Use ERB, CSS, HTML and JavaScript only for reference. Do not ship a web view, scripts or web templates. Reuse the existing brand vector as an image asset.

This build includes the offline dashboard, course sheets, review toggles, upcoming assignments and read-only to-dos. No live sign-in or synchronization. Try selecting Mathematics and marking a low grade reviewed. Relaunch to check the saved state. Tap Reviewed again to undo.
