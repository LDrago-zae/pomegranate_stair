# Engine ownership

Flutter and Godot share one binary. They do not share types. The contract is JSON in `contracts/bridge.md`.

Flutter owns screens, navigation, inventory, currencies, ads, in-app purchases, settings, and the save file. Flutter never simulates the playfield.

Godot owns the 2D scene: movement, physics, animation, particles, and hit stop. Godot never shows a shop, never stores a price, and never writes the save.

Keep one Godot process warm. Mount it once in the shell and hide it under other routes. Do not dispose the Android view between levels. `flutter_godot` 0.0.3 kills the process when the platform view is disposed. Hot restart blanks the view. Prefer hot reload, or a full rebuild.

During play, Godot is full screen. Flutter sheets belong on pause, fail, and win only. Move-pad and action touches go to Godot, not to widgets painted on the view.

Feature GDScript talks to the `GodotBridge` autoload only.

Version 1 has no custom server and no accounts. Drift is the only save writer. Ads (`google_mobile_ads`) run on Flutter routes between levels, never inside the Godot view. Purchases use `in_app_purchase`. Analytics and crashes wait. When added, use Firebase Analytics and Crashlytics from Dart, behind a compile flag, with a no-op when the flag is off.

Placeholder ids, rename before release:

- Dart package: `placeholder_app`
- Android application id: `com.placeholder.placeholder_app`
- iOS bundle id: `com.placeholder.placeholderApp`

Android embed is `flutter_godot` 0.0.3 (hybrid composition, Godot library 4.4.1 inside that package). The Godot project itself is 4.7, Mobile renderer, GDScript only. iOS does not use that package and does not use pub.dev `libgodot` 0.0.1. The Swift platform view in `ios/Runner/GodotEmbedSpike.swift` is an unproven spike. The play route shows "iOS embed not proven" until one scene runs on a device.
