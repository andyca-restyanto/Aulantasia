"""Membuat efek suara sementara di assets/audio/sfx/ (sfx_{nama}.wav), semuanya disintesis di sini.

Untuk memakai suara jadi, cukup taruh sfx_{nama}.ogg atau .mp3 di folder yang sama: AudioManager
mendahulukannya. Butuh numpy. Jalankan:
    python tools/build_sfx.py
"""
import wave
from pathlib import Path

import numpy as np

OUTPUT = Path(__file__).resolve().parent.parent / 'assets/audio/sfx'
RATE = 22050
rng = np.random.default_rng(11)


def time(seconds):
    return np.arange(int(seconds * RATE)) / RATE


def noise(seconds, smooth):
    """Derau; `smooth` makin besar makin rendah suaranya."""
    samples = rng.normal(size=int(seconds * RATE))
    samples = np.convolve(samples, np.ones(smooth) / smooth, 'same')
    return samples / np.max(np.abs(samples))


def sweep(seconds, start, end):
    """Nada sinus yang meluncur dari `start` ke `end` Hz."""
    return np.sin(2 * np.pi * np.cumsum(np.geomspace(start, end, int(seconds * RATE))) / RATE)


def bells(seconds, notes, gap, decay):
    """Denting lonceng berurutan; `notes` dalam Hz."""
    t = time(seconds)
    result = np.zeros(len(t))
    for index, note in enumerate(notes):
        offset = int(index * gap * RATE)
        local = t[:len(t) - offset]
        result[offset:] += (
            np.sin(2 * np.pi * note * local)
            + .35 * np.sin(2 * np.pi * note * 2.76 * local) * np.exp(-local * 6)
        ) * np.exp(-local * decay)
    return result


def swell(seconds):
    """Amplop yang naik lalu turun."""
    return np.sin(np.pi * time(seconds) / seconds) ** 1.5


def save(name, samples):
    fade = min(len(samples) // 4, int(.02 * RATE))
    samples = samples / np.max(np.abs(samples)) * .85
    samples[:60] *= np.linspace(0, 1, 60)
    samples[-fade:] *= np.linspace(1, 0, fade)
    with wave.open(str(OUTPUT / f'sfx_{name}.wav'), 'wb') as file:
        file.setnchannels(1)
        file.setsampwidth(2)
        file.setframerate(RATE)
        file.writeframes((samples * 32767).astype('<i2').tobytes())
    print(f'{name:8} {len(samples) / RATE:.2f}s')


OUTPUT.mkdir(parents=True, exist_ok=True)
save('cast', (sweep(.6, 260, 780) + .5 * sweep(.6, 392, 1170)) * swell(.6))
save('shot', (noise(.3, 3) * .7 + sweep(.3, 1400, 300)) * np.exp(-time(.3) * 11))
save('slash', np.diff(noise(.26, 2), prepend=0) * swell(.26))
save('blast', (noise(.9, 14) + .9 * sweep(.9, 120, 35)) * np.exp(-time(.9) * 5))
save('thunder', (noise(.8, 2) * np.exp(-time(.8) * 16) + noise(.8, 24) * np.exp(-time(.8) * 4))
     * (1 + .6 * np.sign(np.sin(2 * np.pi * 37 * time(.8)))))
save('wind', noise(1.0, 9) * swell(1.0))
save('light', bells(.9, [1047, 1568, 2093], .05, 5))
save('impact', (noise(.25, 6) + sweep(.25, 220, 60)) * np.exp(-time(.25) * 16))
# Sentuhan Batu Jalan: nada naik lalu lonceng jauh.
save('waystone', sweep(.7, 180, 900) * swell(.7) + .7 * bells(.7, [784, 1175], .12, 6))
save('heal', bells(1.3, [523, 659, 784, 1047, 1319], .09, 3.5))


def hooves(seconds, beats):
    """Tapak kuda di tanah; `beats` = (detik, kerasnya)."""
    result = np.zeros(int(seconds * RATE))
    for start, volume in beats:
        thud = (.8 * sweep(.11, 150, 62) + .5 * noise(.11, 7)) * np.exp(-time(.11) * 38)
        offset = int(start * RATE)
        result[offset:offset + len(thud)] += thud * volume
    return result


def neigh(seconds):
    """Ringkikan: nada serak yang naik cepat, lalu turun sambil bergetar."""
    t = time(seconds)
    pitch = np.interp(t / seconds, [0, .12, .35, 1], [620, 1150, 980, 430])
    pitch *= 1 + .085 * np.sin(2 * np.pi * 13 * t) * np.clip(t * 5, 0, 1)
    phase = 2 * np.pi * np.cumsum(pitch) / RATE
    voice = sum(np.sin(phase * k) * level for k, level in ((1, 1), (2, .75), (3, .5), (4, .35), (5, .2)))
    rasp = 1 + .35 * np.sign(np.sin(2 * np.pi * 47 * t))
    breath = noise(seconds, 2) * .5
    shape = np.interp(t / seconds, [0, .06, .55, 1], [0, 1, .7, 0])
    return (voice * rasp + breath) * shape * (.75 + .25 * np.sin(2 * np.pi * 13 * t))


# Satu putaran pacuan: tiga ketukan, lalu melayang.
save('hooves', hooves(.42, [(0, .8), (.1, .7), (.19, 1)]))
save('neigh', neigh(1.15))


def chain_lift(seconds):
    """Rem lepas, lalu rantai berderak makin cepat di atas gemuruh roda; menjauh di akhir."""
    t = time(seconds)
    result = noise(seconds, 60) * .35 + .12 * np.sin(2 * np.pi * 46 * t)
    beat, gap = .5, .2
    while beat < seconds - .15:
        offset = int(beat * RATE)
        local = time(.12)
        pitch = rng.uniform(.92, 1.08)
        link = (np.sin(2 * np.pi * 820 * pitch * local) + .6 * np.sin(2 * np.pi * 2130 * pitch * local)
                + .5 * rng.normal(size=len(local))) * np.exp(-local * 48)
        result[offset:offset + len(local)] += link * rng.uniform(.35, .6)
        beat += gap
        gap = max(.1, gap * .97)
    clunk = (noise(.3, 8) + sweep(.3, 170, 50)) * np.exp(-time(.3) * 13)
    result[:len(clunk)] += clunk
    return result * np.minimum(1, (seconds - t) / 1.6)


save('chain_lift', chain_lift(5.2))

# Pipa uap pecah: letupan, lalu desis tinggi yang mereda.
hiss = np.diff(noise(3.0, 2), prepend=0) * np.minimum(1, time(3.0) / .05) * np.exp(-time(3.0) * .9)
hiss[:int(.5 * RATE)] += 1.1 * (noise(.5, 12) + sweep(.5, 140, 45)) * np.exp(-time(.5) * 9)
save('steam', hiss)
