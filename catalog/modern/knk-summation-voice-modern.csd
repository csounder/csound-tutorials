<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-summation-voice-modern.csd: Discrete Summation Voice
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

g_cosine@global:i = ftgen(0, 0, 16384, 11, 1, 1)

// buzzy brass sounds
opcode dfma(amp:k, cps:k, mod0:k):a
  mod:k = mod0

  mod = limit:k(mod, 0, 1)               // can blow up Csound beyond this.
  k1:k = mod * 0.78

  ksq:k = k1 * k1
  kmp:k = -2 * k1
  k2:k = 1 + ksq

  a2:a = gbuzz(abs(kmp), cps, 3, 1, k1 * 3, g_cosine, -tival())

  a2 *= -1                               // for some reason, flipping the signal causes an amp buildup.
  // when phase init is skipped.

  a3:a = a2 + k2                         // a3 is high (1.76) but stable
  k3:k = sqrt((1 - ksq) / (1 + ksq))     // amp norm. func.
  a1:a = oscili:a(k3, cps, -1, -tival()) // a1 is stable (0.8)

  shifter:k = rspline:k(-1 * mod, mod, (mod + 1) * 3, (mod + 1) * 7)

  a3 = pdhalfy(a3, shifter * 0.8, 0, 1)  // => this line is fine

  a3 = a1 / a3

  // a3 *= linseg(-tival(),0.05,1)
  sig:a = amp * a3
  xout sig
endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  mod:k init 0.6                         // Modulation, 0 to 1
  send:k init 0.15                       // Reverb, 0 to 1
  env:k = linen:k(amp, 0.02, p3, 0.08)
  kcps:k init icps
  sig:a = dfma(env, kcps, mod)
  aL:a = sig
  aR:a = sig
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                 // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.5  55 90
i 1  0.5 0.5  60 75
i 1  1   0.5  64 85
i 1  1.5 1.4  67 80
i 1  3   0.4  64 100
i 1  3.5 2    67 90
i 1  6   3    48 75
i 1  6   3    60 85
i 1  6   3    64 80
i 1  6   3    67 100
i 99 0   11.5
e
</CsScore>
</CsoundSynthesizer>
