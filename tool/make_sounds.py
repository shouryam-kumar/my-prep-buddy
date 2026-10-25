"""Makes the app's short feedback sounds (assets/audio/fb_*.wav).

Soft sine tones with gentle fades, mono 16-bit 44.1 kHz, kept quiet so
they sit under speech and music. Re-run to retune:

    python3 tool/make_sounds.py
"""
import math
import struct
import wave

RATE = 44100
VOLUME = 0.4  # of full scale (played on the media volume)


def tone(freq, dur, start=0.0, decay=6.0):
    """(start, samples) for one note with a quick attack and a soft decay."""
    n = int(RATE * dur)
    out = []
    for i in range(n):
        t = i / RATE
        attack = min(1.0, t / 0.008)
        env = attack * math.exp(-decay * t)
        # a touch of the octave makes it bell-like rather than a beep
        s = math.sin(2 * math.pi * freq * t) + 0.25 * math.sin(4 * math.pi * freq * t)
        out.append(s * env / 1.25)
    return start, out


def mix(notes, total):
    buf = [0.0] * int(RATE * total)
    for start, samples in notes:
        at = int(RATE * start)
        for i, s in enumerate(samples):
            if at + i < len(buf):
                buf[at + i] += s
    peak = max(1e-9, max(abs(x) for x in buf))
    return [x / peak for x in buf]


def write(name, samples):
    with wave.open(f'assets/audio/{name}.wav', 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(b''.join(struct.pack('<h', int(VOLUME * 32767 * s)) for s in samples))


# Right: two notes rising (E5, then A5).
write('fb_right', mix([tone(659.25, 0.16), tone(880.0, 0.22, start=0.07)], 0.32))
# Wrong: one soft low note falling a step (A3 to G3), no buzz.
write('fb_wrong', mix([tone(220.0, 0.12, decay=10), tone(196.0, 0.18, start=0.08, decay=9)], 0.28))
# Streak: a warm rising triad (C5, E5, G5).
write('fb_streak', mix([tone(523.25, 0.3, 0.0, 4), tone(659.25, 0.3, 0.09, 4), tone(783.99, 0.4, 0.18, 3.5)], 0.6))
# XP: a quick high sparkle (B5, then E6).
write('fb_xp', mix([tone(987.77, 0.1, decay=14), tone(1318.5, 0.14, start=0.05, decay=12)], 0.2))
# Combo: a quick bright run up (E5, G#5, B5, E6) for three right in a row.
write('fb_combo', mix([tone(659.25, 0.12, 0.0, 9), tone(830.61, 0.12, 0.06, 9), tone(987.77, 0.12, 0.12, 9),
                       tone(1318.5, 0.26, 0.18, 6)], 0.46))
print('done')
