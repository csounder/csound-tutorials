<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-octave-modern.csd: Risset's Endless Octaves as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// RissOctave-Udo by Giorgio Zucco

opcode RissOctave(amp:k, freq:k, rate:k, func:i):a

  gtemp2@global:i = ftgen(0, 0, 128, 8, 0, 0.5, 0, 63.5, 1, 63.5, 0, 0.5, 0)

  // irise

  phsoff:i = (65 / 5) * 0.01

  ka1:k = amp
  ph1:i = 0
  amp1:k = poscil:k(ka1, rate, gtemp2, ph1)
  freq1:k = freq
  sig1:a = poscil:a(amp1, freq1, func)

  ka2:k = amp
  ph2:i = ph1 + phsoff
  amp2:k = poscil:k(ka2, rate, gtemp2, ph2)
  freq2:k = freq * 2
  sig2:a = poscil:a(amp2, freq2, func)

  ka3:k = amp
  ph3:i = ph2 + phsoff
  amp3:k = poscil:k(ka3, rate, gtemp2, ph3)
  freq3:k = freq * 3
  sig3:a = poscil:a(amp3, freq3, func)

  ka4:k = amp
  ph4:i = ph3 + phsoff
  amp4:k = poscil:k(ka4, rate, gtemp2, ph4)
  freq4:k = freq * 4
  sig4:a = poscil:a(amp4, freq4, func)

  ka5:k = amp
  ph5:i = ph4 + phsoff
  amp5:k = poscil:k(ka5, rate, gtemp2, ph5)
  freq5:k = freq * 5
  sig5:a = poscil:a(amp5, freq5, func)

  add:a = sig1 + sig2 + sig3 + sig4 + sig5
  // kenv      linseg    0,p3/2,1,p3/2,0
  aout:a = add
  declick:k = linsegr:k(0.01, 0.01, 1, 0.33 * 1, 0)
  xout aout * 0.5 * declick
endop

instr 1

  level:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissOctave(level, freq, 0.1, 1)

  outs a1 / 66873, a1 / 66873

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
