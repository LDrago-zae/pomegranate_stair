# Engine ownership

Flutter and Godot share one binary. They do not share types. The contract is JSON in `contracts/bridge.md`.

Flutter owns screens, navigation, inventory, currencies, ads, in-app purchases, settings, and the save file. Flutter never simulates the playfield.

Godot owns the 2D scene: movement, physics, animation, particles, and hit stop. Godot never shows a shop, never stores a price, and never writes the save.

Keep one Godot process warm. Mount it once in the shell and hide it under other routes. Do not dispose the Android view between levels. `flutter_godot` kills the process when the platform view is disposed. Hot restart blanks the view. Prefer hot reload, or a full rebuild.

During play, Godot is full screen. Flutter sheets belong on pause, fail, and win only. Move-pad and action touches go to Godot, not to widgets painted on the view.

Feature GDScript talks to the `GodotBridge` autoload only.

Version 1 has no custom server and no accounts. Drift is the only save writer. Ads (`google_mobile_ads`) run on Flutter routes between levels, never inside the Godot view. Purchases use `in_app_purchase`. Analytics and crashes wait. When added, use Firebase Analytics and Crashlytics from Dart, behind a compile flag, with a no-op when the flag is off.

Placeholder ids, rename before release:

- Dart package: `placeholder_app`
- Android application id: `com.placeholder.placeholder_app`
- iOS bundle id: `com.placeholder.placeholderApp`

The Godot project is 4.7, Mobile renderer, GDScript only.

Android embed is `packages/flutter_godot`, our fork of `flutter_godot` 0.0.3 moved to the Godot 4.7.2 library (16 KB aligned, which Google Play requires). Keep that library in step with the editor version.

iOS embed is `ios/Runner/GodotEmbed.swift` on SwiftGodotKit (Godot 4.7, pinned revision, minimum iOS 17). It uses the same channel names as Android. It is not proven until one scene runs on a device. Xcode asks you to trust the `SwiftGodotMacroLibrary` macro before the first build.
