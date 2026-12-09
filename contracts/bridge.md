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

## Events

### ready

Sent when a level command has been accepted.

```json
{"event":"ready","level_id":"room_0"}
```

### cleared

```json
{"event":"cleared","level_id":"room_0"}
```

### failed

```json
{"event":"failed","level_id":"room_0","reason":"placeholder"}
```

### telemetry

```json
{"event":"telemetry","name":"paused","fields":{}}
```
