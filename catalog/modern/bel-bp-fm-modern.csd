<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-bp-fm-modern.csd: Bohlen-Pierce FM, Side to Side
// Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0
gSine@global:i = ftgen(1, 0, 16384, 10, 1)
// the Bohlen-Pierce scale: 13 steps in a twelfth (3 to 1)
gPierce@global:i = ftgen(22, 0, -32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)
instr 1
  vol:k init 0.7   // Volume, 0 to 1
  det:k init 2.4   // Detuning of the right side in Hz, 0.1 to 3
  kpan:k init 7.2  // Speed of the panning, 1 to 13.3
  jit:k init 0.6   // Drift in Hz, 0 to 10
  ndx:k init 3.4   // Index, 1 to 6
  Atk:k init 0.02  // Attack in seconds, 0.01 to 1
  Rel:k init 0.8   // Release in seconds, 0.5 to 2
  rvb:k init 0.35  // Reverb send, 0 to 1
  amp:i = p5 / 127 * 0.3
  frq:i = cpstuni(p4, gPierce)
  gate:k = madsr:k(i(Atk), 0.21, 0.78, i(Rel))
  klfo:k = lfo:k(0.5, kpan, 2)
  klfo = klfo + 0.5
  jit1:k = jitter(jit, 12, 18)
  jit2:k = jitter(jit, 13, 33)
  sig1:a = foscil(amp * gate, frq + jit1, 1, 2, ndx + 2, 1)
  sig2:a = foscil(amp * gate, frq + jit2, 1, 2, ndx + 4, 1)
  sig3:a = foscil(amp * gate, frq + det, 1, 2, ndx + 3, 1)
  sigL:a = (sig1 + sig2) * vol
  sigR:a = (sig1 + sig3) * vol
  kpl:k = port(sqrt(klfo), 0.005)
  kpr:k = port(sqrt(1 - klfo), 0.005)
  Left:a = sigL * kpl
  Right:a = sigR * kpr
  ga1 = ga1 + Left * rvb
  ga2 = ga2 + Right * rvb
  outs Left, Right
endin

instr 20
  denorm ga1, ga2
  aL:a, aR:a reverbsc ga1, ga2, 0.85, 12000, 44100, 0.5, 1
  outs aL, aR
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.66 47 100
i 1  0.6 0.66 53 80
i 1  1.2 0.66 60 90
i 1  1.8 0.66 66 85
i 1  2.4 0.66 69 95
i 1  3   0.66 73 110
i 1  3.6 0.66 69 90
i 1  4.2 0.66 66 80
i 1  4.8 3    47 80
i 1  4.8 3    60 80
i 1  4.8 3    66 80
i 1  4.8 3    70 80
i 20 0   11
e
</CsScore>
</CsoundSynthesizer>
