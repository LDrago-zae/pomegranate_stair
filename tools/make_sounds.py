#!/usr/bin/env python3
"""Synthesise the game's short clay sounds into godot/assets/sounds."""
import math, random, struct, wave
from pathlib import Path

RATE = 22050
OUT = Path(__file__).resolve().parent.parent / "godot/assets/sounds"


def tone(length, start, end, noise=0.0, decay=6.0, volume=0.6, harmonic=0.3):
    rng, phase, low, out = random.Random(7), 0.0, 0.0, []
    count = int(RATE * length)
    for i in range(count):
        t = i / count
        phase += 2 * math.pi * (start * (end / start) ** t) / RATE
        low += 0.35 * (rng.uniform(-1, 1) - low)
        body = math.sin(phase) + harmonic * math.sin(2.76 * phase)
        fade = min(1.0, i / 60) * math.exp(-decay * t) * min(1.0, (count - i) / 200)
        out.append(volume * fade * ((1 - noise) * body / (1 + harmonic) + noise * 1.6 * low))
    return out


def chain(*parts):
    """Overlay (offset seconds, samples) pairs."""
    size = max(int(o * RATE) + len(s) for o, s in parts)
    out = [0.0] * size
    for offset, samples in parts:
        for i, value in enumerate(samples):
            out[int(offset * RATE) + i] += value
    return out


SOUNDS = {
    "jump": tone(0.16, 260, 520, 0.05, 4),
    "land": tone(0.12, 150, 80, 0.5, 6, 0.5),
    "dash": tone(0.22, 700, 260, 0.85, 4, 0.6),
    "swing": tone(0.10, 900, 420, 0.8, 4, 0.35),
    "hit": tone(0.14, 420, 210, 0.35, 7, 0.7),
    "break": chain((0, tone(0.25, 300, 90, 0.6, 6, 0.6)), (0.03, tone(0.12, 1300, 900, 0.2, 8, 0.25)),
                   (0.09, tone(0.12, 1700, 1100, 0.2, 8, 0.2))),
    "spark": chain((0, tone(0.18, 1046, 1046, 0, 6, 0.3)), (0.07, tone(0.25, 1568, 1568, 0, 6, 0.3))),
    "hurt": tone(0.28, 330, 130, 0.25, 4, 0.6),
    "door": chain((0, tone(0.3, 110, 80, 0.4, 5, 0.5)), (0.12, tone(0.35, 523, 523, 0, 5, 0.25)),
                  (0.22, tone(0.4, 784, 784, 0, 5, 0.25))),
    "clear": chain(*[(i * 0.1, tone(0.4, f, f, 0, 5, 0.25)) for i, f in enumerate((523, 659, 784, 1046))]),
    "fail": chain(*[(i * 0.15, tone(0.45, f, f * 0.97, 0.03, 4, 0.3)) for i, f in enumerate((440, 349, 294))]),
}

if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    for name, samples in SOUNDS.items():
        with wave.open(str(OUT / f"{name}.wav"), "wb") as f:
            f.setnchannels(1); f.setsampwidth(2); f.setframerate(RATE)
            f.writeframes(b"".join(struct.pack("<h", int(max(-1, min(1, s)) * 32000)) for s in samples))
    print(f"wrote {len(SOUNDS)} sounds")
