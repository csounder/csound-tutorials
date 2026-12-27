<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-twin-moog-modern.csd: Twin Moog for the Bela
// Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  vol:k init 0.9   // Volume, 0 to 1
  pwR:k init 0.5   // Speed of the pulse width, 0.01 to 3
  Cut:k init 1800  // Cutoff, 80 to 4000
  Res:k init 0.2   // Resonance, 0.01 to 0.88
  Atk:k init 0.01  // Attack in seconds, 0.001 to 1
  Rel:k init 0.5   // Release in seconds, 0.01 to 1
  amp:i = p5 / 127 * 0.16
  cps:k = cpsmidinn(p4)
  klfo:k = lfo:k(0.4, pwR, 1)
  klfo = klfo + 0.5
  sigL:a = vco2(amp, (cps + rnd(0.43)) * 1.01, 2, klfo, 1, 0.25)
  sigR:a = vco2(amp, cps + rnd(0.43), 2, klfo, 1, 0.25)
  Cut = port(Cut, 0.01)
  filtL:a = moogvcf2(sigL, Cut + rnd(30), Res + rnd(0.1))
  filtR:a = moogvcf2(sigR, Cut + rnd(40), Res + rnd(0.1))
  gate:k = madsr:k(i(Atk), 0.1, 0.7, i(Rel))
  outs (filtL + sigL) * gate * vol, (filtR + sigR) * gate * vol
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 36 100
i 1 0.6 0.66 48 80
i 1 1.2 0.66 51 90
i 1 1.8 0.66 55 85
i 1 2.4 0.66 48 95
i 1 3   0.66 58 110
i 1 3.6 0.66 55 90
i 1 4.2 0.66 53 80
i 1 4.8 3    36 80
i 1 4.8 3    48 80
i 1 4.8 3    55 80
i 1 4.8 3    58 80
e
</CsScore>
</CsoundSynthesizer>
