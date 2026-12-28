"""Makes DrB-small.sf2: Csound plays the sounds, and this program cuts them apart and writes the font."""
import subprocess, wave, math, numpy as np
from sf2 import make
KEYS = [45, 57, 69, 81]; ZONES = [(0, 50), (51, 62), (63, 74), (75, 127)]
J = []                                       # (name, score line, seconds, root key, loop: (start, end) in seconds or None)
for v, b in (("soft", .35), ("hard", 1)):
    for k in KEYS: J.append((f"Glass {k} {v}", f"{{t}} 1 {{t}}", 1, k, b, 1.3, (1.0, None)))
for v, b in (("soft", .3), ("hard", 1)):
    for k in KEYS: J.append((f"Voice {k} {v}", "", 2, k, b, 1.5, (.8, 1.4)))
for k in (33, 45): J.append((f"Bass {k}", "", 4, k, 1, .9, (.8, None)))
DR = {36: "Bass drum", 38: "Snare drum", 39: "Clap", 42: "Closed hat", 45: "Low tom", 46: "Open hat", 48: "High tom", 49: "Cymbal", 56: "Cowbell"}
LN = {36: .35, 38: .2, 39: .18, 42: .07, 45: .35, 46: .5, 48: .35, 49: 1.1, 56: .25}
for k in DR: J.append((DR[k], "", 5, k, 1, LN[k], None))
SH = {48: ("Engine", 2, (0, 2)), 50: ("Laser", .3, None), 52: ("Door", .7, None), 53: ("Alarm", 1, (0, 1)), 55: ("Beam", 1.5, None), 57: ("Warp", 1.27, None), 59: ("Computer", .8, None), 60: ("Hello", .42, None)}
for k, (n, l, lp) in SH.items(): J.append((n, "", 6, k, 1, l, lp))
t, sco = 0, ""
for j in J: sco += f"i {j[2]} {t:.3f} {j[5] + .3:.3f} {j[3]} {j[4]}\n"; t += j[5] + .4
open("/tmp/font.csd", "w").write(open("sounds.csd").read().replace("SCORE", sco))
subprocess.run(["/usr/bin/csound", "-W", "-f", "-m0", "-d", "-o", "/tmp/font.wav", "/tmp/font.csd"], check=True, capture_output=True)
from scipy.io import wavfile
from scipy.signal import resample_poly
R0, x = wavfile.read("/tmp/font.wav"); S = []; t = 0
for n, _, ins, k, b, l, lp in J:
    y = x[int(round(t * R0)):][:int(round((l + .25) * R0))].astype(float).copy(); SR = R0
    if ins < 5: y = resample_poly(y, 1, 2); SR = R0 // 2                                           # half the numbers are enough for these
    t += l + .4; f = 440 * 2 ** ((k - 69) / 12); a = e = 0
    if lp:
        a = int(lp[0] * SR); c = SR / f
        if lp[1] is None: q = max(1, round(.05 * SR / c)); e = a + round(q * c)                  # a few cycles. The error of the pitch is far below a cent
        elif ins == 2: q = round((lp[1] - lp[0]) * f); e = a + round(q * c)                      # three waves of the vibrato, a whole number of cycles
        else: e = a + int(round((lp[1] - lp[0]) * SR))
        w = min(int(.04 * SR), a or 10 ** 9, len(y) - e, (e - a) // 2)                            # the seam: the end of the loop is faded into what comes before its start
        if a >= w: r = np.linspace(0, 1, w); y[e - w:e] = y[e - w:e] * (1 - r) + y[a - w:a] * r
        else: r = np.linspace(0, 1, w); y[a:a + w] = y[a:a + w] * r + y[e:e + w] * (1 - r)
        y = y[:e + 8]; y[e:e + 8] = y[a:a + 8]
    else: y = y[:int(l * SR)]; r = min(len(y), 400); y[-r:] *= np.linspace(1, 0, r)
    g = {1: .8, 2: .8, 4: .8, 5: .9, 6: .7}[ins] / max(1e-6, abs(y).max()) * (.75 if "soft" in n else 1)
    S.append((n, [int(v) for v in np.clip(y * g * 32767, -32767, 32767)], SR, k, a, e))
SR = R0; org = [int(round(32767 * .7 * (math.sin(2 * math.pi * 220 * i / SR) * 4 + math.sin(2 * math.pi * 440 * i / SR) * 2 + math.sin(2 * math.pi * 660 * i / SR)) / 7)) for i in range(2205 * 2 + 8)]
S.append(("Organ 57", org, SR, 57, 2205, 4410))
at = [s[0] for s in S].index
two = lambda w: [(lo, hi, *v, at(f"{w} {k} {s}"), 1) for (lo, hi), k in zip(ZONES, KEYS) for s, v in (("soft", (0, 79)), ("hard", (80, 127)))]
one = lambda s, l=1: [(0, 127, 0, 127, at(s), l)]
I = [("Glass keys", two("Glass")), ("Voices", two("Voice")), ("Organ", one("Organ 57")), ("Bass", [(0, 39, 0, 127, at("Bass 33"), 1), (40, 127, 0, 127, at("Bass 45"), 1)]),
     ("Voice, one sample", one("Voice 57 hard")), ("Voices, one layer", [(lo, hi, 0, 127, at(f"Voice {k} hard"), 1) for (lo, hi), k in zip(ZONES, KEYS)]), ("Voice, no loop", one("Voice 57 hard", 0)),
     ("The ship", [(k, k, 0, 127, at(SH[k][0]), 1 if SH[k][2] else 0) for k in SH]), ("Drums", [(k, k, 0, 127, at(DR[k]), 0) for k in DR])]
P = [(n, i, 0, i) for i, (n, _) in enumerate(I[:8])] + [("Drums", 0, 128, 8)]
if __name__ == "__main__":
    make("DrB-small.sf2", "Dr.B small font", S, I, P); print(len(open("DrB-small.sf2", "rb").read()), len(S), [(s[0], len(s[1]), s[4], s[5]) for s in S][:3])
