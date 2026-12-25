<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-fm1-modern.csd: Live Code Synth: FM1
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

// Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
opcode declick(ain:a):a
  env:a = linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
  xout ain * env
endop

// FM 3:1 C:M ratio, 2->0.025 index, nice for bass
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  car:k init 1     // Carrier, 1 to 8 step 1
  mod:k init 3     // Modulator, 1 to 12 step 1
  index:k init 1   // FM index, 0 to 6
  kpan:k init 0.5  // Pan, 0 to 1
  send:k init 0.2  // Reverb, 0 to 1

  sig:a = foscili(amp, cps, car, mod, expon:k(2, 0.2, 0.025) * index)
  sig = declick(sig) * 0.5

  aL:a, aR:a pan2 sig, kpan
  outs aL * 2.2, aR * 2.2
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99           // the reverb of the library's mixer
  size:k init 0.7  // Reverb size, 0.3 to 0.97
  aL:a, aR:a reverbsc grvL, grvR, size, 12000
  outs aL * 2.2, aR * 2.2
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.6  36 90
i 1  0.6 0.6  43 75
i 1  1.2 0.6  48 85
i 1  1.8 0.6  51 80
i 1  2.4 0.6  55 100
i 1  3   0.6  60 90
i 1  3.6 0.6  58 75
i 1  4.2 1.2  55 85
i 1  5.6 3    36 80
i 1  5.6 3    48 100
i 1  5.6 3    51 90
i 1  5.6 3    55 75
i 99 0   11.1
e
</CsScore>
</CsoundSynthesizer>
