# Original intro tune for the app, written and synthesised here (no samples, no outside recordings).
# Style: a shamisen-like lead over koto-like arpeggios and a soft low drone, in the miyako-bushi
# scale on E (E F A B C). About 26 seconds, with a gentle fade at the end.
import sys, wave
import numpy as np

SR = 44100
BPM = 80.0
BEAT = 60.0 / BPM
NOTE = {'E3': 52, 'F3': 53, 'A3': 57, 'B3': 59, 'C4': 60, 'E4': 64, 'F4': 65, 'A4': 69, 'B4': 71,
        'C5': 72, 'E5': 76, 'F5': 77, 'A2': 45, 'E2': 40, 'B2': 47}
hz = lambda m: 440.0 * 2 ** ((m - 69) / 12)
rng = np.random.default_rng(7)

# Lead melody, bar by bar (note, beats). '~' before a note means a slide up into it.
MEL = [
    [('E4', 1), ('F4', .5), ('A4', .5), ('~B4', 1.5), ('A4', .5)],
    [('C5', 1), ('B4', .5), ('A4', .5), ('F4', 1), ('E4', 1)],
    [('A4', .5), ('B4', .5), ('C5', 1), ('~E5', 1), ('C5', .5), ('B4', .5)],
    [('A4', 1.5), ('F4', .5), ('E4', 2)],
    [('E5', 1), ('F5', .5), ('E5', .5), ('C5', 1), ('B4', 1)],
    [('A4', .5), ('B4', .5), ('C5', .5), ('B4', .5), ('A4', 1), ('F4', 1)],
    [('E4', .5), ('F4', .5), ('A4', 1), ('~B4', .5), ('A4', .5), ('F4', 1)],
    [('~E4', 4)],
]
# Koto arpeggio per bar: notes struck on eighth notes.
KOTO = [
    ['E3', 'B3', 'E4', 'B3', 'F4', 'B3', 'E4', 'B3'],
    ['A3', 'E4', 'A4', 'E4', 'F3', 'C4', 'F4', 'C4'],
    ['A3', 'E4', 'C5', 'E4', 'A3', 'E4', 'B4', 'E4'],
    ['F3', 'C4', 'A4', 'C4', 'E3', 'B3', 'E4', 'B3'],
    ['A3', 'E4', 'A4', 'E4', 'C4', 'A4', 'E5', 'A4'],
    ['F3', 'C4', 'F4', 'C4', 'A3', 'E4', 'A4', 'E4'],
    ['E3', 'B3', 'F4', 'B3', 'A3', 'E4', 'F4', 'E4'],
    ['E3', 'B3', 'E4', 'F4', 'A4', 'B4', 'C5', 'E5'],  # closing run, like a glissando
]

total = int(SR * (8 * 4 * BEAT + 3.0))
out = np.zeros((total, 2))

def pluck(f, dur, bright, decay, inharm=0.0003, bend=False, pick=0.15):
    n = int(SR * dur)
    t = np.arange(n) / SR
    if bend:  # slide up a semitone over 90 ms, the way a player pushes into a note
        ratio = 2 ** (-1 / 12) + (1 - 2 ** (-1 / 12)) * np.clip(t / 0.09, 0, 1)
    else:
        ratio = np.ones(n)
    phase = 2 * np.pi * np.cumsum(f * ratio) / SR
    y = np.zeros(n)
    for k in range(1, 26):
        fk = f * k * np.sqrt(1 + inharm * k * k)
        if fk > SR / 2.2:
            break
        amp = abs(np.sin(np.pi * k * pick)) / (k ** (2.0 - bright))
        y += amp * np.sin(phase * fk / f) * np.exp(-t * decay * (1 + 0.35 * k))
    return y

def place(sig, start, gain, pan):
    i = int(start * SR)
    j = min(total, i + len(sig))
    sig = sig[:j - i]
    out[i:j, 0] += sig * gain * (1 - pan) ** 0.5
    out[i:j, 1] += sig * gain * (1 + pan) ** 0.5

# Lead: bright, quick decay, a little buzz (like the shamisen's sawari) from soft clipping and a noise tick.
t0 = 0.0
for bar in MEL:
    for name, beats in bar:
        bend = name.startswith('~')
        f = hz(NOTE[name.lstrip('~')])
        dur = max(beats * BEAT + 0.6, 0.9)
        s = pluck(f, dur, bright=1.25, decay=2.6, bend=bend, pick=0.12)
        s = np.tanh(s * 2.2) / 2.2
        tick = rng.standard_normal(int(SR * 0.012)) * np.linspace(1, 0, int(SR * 0.012)) * 0.25
        s[:len(tick)] += tick
        place(s, t0, 0.42, 0.18)
        t0 += beats * BEAT

# Koto: softer, longer ring, plucked nearer the middle.
for b, bar in enumerate(KOTO):
    for e, name in enumerate(bar):
        start = (b * 4 + e * 0.5) * BEAT
        s = pluck(hz(NOTE[name]), 2.4, bright=0.55, decay=1.1, pick=0.27)
        place(s, start, 0.22 if b < 7 else 0.26, -0.3)

# Low drone, swelling in and out, an octave below the tonic.
n = total
t = np.arange(n) / SR
drone = (np.sin(2 * np.pi * hz(NOTE['E2']) * t) + 0.35 * np.sin(2 * np.pi * hz(NOTE['B2']) * t)) * 0.06
env = np.clip(t / 3, 0, 1) * np.clip((total / SR - t) / 4, 0, 1)
out[:, 0] += drone * env
out[:, 1] += drone * env

# Small hall: convolve with a short decaying noise tail.
ir_len = int(SR * 1.6)
ir = rng.standard_normal((ir_len, 2)) * np.exp(-np.arange(ir_len) / SR * 4.0)[:, None]
ir[0] = 0
wet = np.zeros_like(out)
L = 1 << int(np.ceil(np.log2(total + ir_len)))
for c in range(2):
    wet[:, c] = np.fft.irfft(np.fft.rfft(out[:, c], L) * np.fft.rfft(ir[:, c], L), L)[:total]
wet *= 0.25 / (np.abs(wet).max() + 1e-9) * np.abs(out).max()
mix = out + wet

# Fade the last three seconds and normalise.
fade = np.ones(total)
fl = int(SR * 3)
fade[-fl:] = np.linspace(1, 0, fl) ** 1.5
mix *= fade[:, None]
mix *= 0.85 / np.abs(mix).max()

pcm = (mix * 32767).astype('<i2')
with wave.open(sys.argv[1], 'wb') as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR)
    w.writeframes(pcm.tobytes())
print('seconds', round(total / SR, 1))
