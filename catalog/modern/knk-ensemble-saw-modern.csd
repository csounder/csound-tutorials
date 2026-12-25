<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-ensemble-saw-modern.csd: String Ensemble Chorus
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

opcode ensemble(source:a, vib0:k):a
  // ensemble from Sean Costello's string ensemble
  vib:k = vib0
  vib *= 3 * 0.00025  // Determines amount of pitch change/vibrato/
  // chorusing. A value of 1 gives moderately thick
  timea:k = oscili:k(4, 0.33)
  timeb:k = oscili:k(4, 0.33, -1, 0.333)
  timec:k = oscili:k(4, 0.33, -1, 0.667)
  timed:k = oscili:k(1, 5.5)
  timee:k = oscili:k(1, 5.5, -1, 0.333)
  timef:k = oscili:k(1, 5.5, -1, 0.667)

  time1:k = (timea + timed) * vib
  time2:k = (timeb + timee) * vib
  time3:k = (timec + timef) * vib
  dummy:a delayr 0.030
  sig1:a = deltapi(time1 + 0.012)
  sig2:a = deltapi(time2 + 0.012)
  sig3:a = deltapi(time3 + 0.012)
  delayw source
  aout:a = (sig1 + sig2 + sig3) * 0.33
  xout aout
endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  depth:k init 1      // Depth, 0 to 3
  send:k init 0.15    // Reverb, 0 to 1
  env:k = linen:k(amp, 0.25, p3, 0.4)
  kcps:k init icps
  saw:a = vco2(env * 0.6, kcps)
  sig:a = ensemble(saw, depth)
  aL:a = sig
  aR:a = sig
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99              // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
