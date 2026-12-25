<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-piano-modern.csd: Chowning Piano
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 2, 3, 1, 1)

opcode CHOWPiano(amp:k, cps:k, func:i):a

  // gitemp100  ftgen 0,0 ,128 ,7, 0, 128 , 1

  ndx:k = expon:k(1, 0.3, 0.01)

  a1:a = foscili(amp, cps, 1, 12, ndx, func)
  a2:a = foscili(amp, cps + 0.1, 1, 12, ndx, func)
  a3:a = foscili(amp, cps - 0.1, 1, 12, ndx, func)

  osc:a = a1 + a2 + a3
  env:k = mxadsr:k(0.01, 0.1, 0.8, 0.1)
  osc = osc * 0.5

  aout:a = osc * env

  xout aout

endop

instr 1

  iampmidi:i = 3000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWPiano(iampmidi, freq, 1)

  outs a1 / 11299, a1 / 11299

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
