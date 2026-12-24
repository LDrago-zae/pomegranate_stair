# Bridge contract

Flutter and Godot do not share types. Flutter sends a JSON string on the `flutter_godot` method channel (`flutter_godot_method`, method `sendData2Godot`, field `data`). Godot replies with a JSON string on the event channel (`flutter_godot_event`, event type `takeString`, field `data`).

Key order does not matter. Godot's `JSON.stringify` sorts keys.

## Commands

### start_level

```json
{"command":"start_level","level_id":"room_0"}
```

### apply_booster

```json
{"command":"apply_booster","booster_id":"placeholder"}
```

### set_options

Sent before every `start_level`. Flutter stores these; Godot only applies them.

```json
{"command":"set_options","sound":true,"haptics":true,"reduce_motion":false}
```

### pause

```json
{"command":"pause"}
```

### resume

```json
{"command":"resume"}
```

### set_skin

```json
{"command":"set_skin","skin_id":"placeholder"}
```

`start_level` also unpauses and resets the landing. Flutter resends it until `ready` arrives, because Godot drops commands sent before it has loaded.

## Events

### ready

Sent when a level command has been accepted.

```json
{"event":"ready","level_id":"room_0"}
```

### cleared

```json
{"event":"cleared","level_id":"room_0","sparks":3}
```

### pause_requested

The pause knob was pressed. Godot has already paused; Flutter shows the sheet.

```json
{"event":"pause_requested"}
```

### failed

```json
{"event":"failed","level_id":"room_0","reason":"placeholder"}
```

### telemetry

```json
{"event":"telemetry","name":"paused","fields":{}}
```
