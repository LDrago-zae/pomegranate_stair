package com.placeholder.placeholder_app

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        // flutter_godot passes this extra to the engine. Without --fullscreen
        // Godot brings the system bars back over the game.
        intent.putExtra("command_line_params", arrayOf("--fullscreen"))
        super.onCreate(savedInstanceState)
    }
}
