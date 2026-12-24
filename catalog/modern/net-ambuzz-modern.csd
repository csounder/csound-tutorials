<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-ambuzz-modern.csd: Ambuzz
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 513, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 513, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 512, .00001, 1, .00001)
Tab6@global:i = ftgen(6, 0, 8192, 10, 1)
Tab7@global:i = ftgen(7, 0, 513, 5, .001, 62, .9, 150, .65, 200, .97, 51, .78, 50, 1)
Tab8@global:i = ftgen(8, 0, 513, 5, .5, 163, .39, 200, .97, 150, .61)
Tab9@global:i = ftgen(9, 0, 513, 7, 0, 105, .4, 31, .25, 105, .65, 31, .50, 105, .90, 31, .75, 105, 1)

// AMBUZZ          Amplitude Modulation Buzz Instrument
// Designed by Garth Molyneux
// University of Texas at Austin Computer Music Studio
// p6     =        rate of modulation
// p7     =        modulation depth %
// p8     =        function for mod rate
// p9     =        function for mod depth
// p10    =        amount of portamento in oct.decimal
// p11    =        function for portamento
instr 1

  cps:i = cpspch(p5)                // portamento design
  oct:i = octpch(p5)
  change:k = oscil1i(0, p10, p3, p11)
  kline:k = cpsoct(oct + change)
  bend:i = cpsoct(oct + p10)
  low:i = (bend < cps ? bend : cps)
  ampfac:i = p4 * p7                // tremolo design
  tsamp:k = oscil1(0, ampfac, p3, p9)
  stfrq:k = oscil1(0, p6, p3, p8)
  trem:k = oscil:k(tsamp, stfrq, 1)
  amp:k = p4 + trem
  knh:k = int((sr * 0.42) / kline)  // main instrument design
  srce:a = buzz(amp, kline, knh, 6)
  bwchg:k = oscil1i(0, (kline * knh), p3, p11)
  kbw:k = bwchg + (kline * 0.001)
  flt1:a = reson(srce, kline, kbw, 1)
  flt:a = reson(flt1, kline, kbw, 1)
  bal:a = balance(flt, srce)
  plk:a = pluck(amp, kline, low, 0, 2, 1.00001)
  snd:a = (bal * 0.8) + (plk * 0.41)
  sig:a = envlpx:a(snd, 0.0001, p3, (p3 * 0.98), 2, 1, 0.01)
  outall sig
endin
</CsInstruments>
<CsScore>
//  AMBUZZ          Score for Amplitude Modulation Buzz by Molyneux
// p6 = rate of modulation
// p7 = modulation depth %
// p8 = function for mod rate
// p9 = function for mod depth
// p10 = amount of portamento in oct.decimal
// p11 = function for portamento
// sine
// linear rise
// linear fall
// exponential rise
// exponential fall
// sine function for buzz unit
// function for modulator rate
// function for modulator depth
// function for portamento
//  ambuzz     p4      p5     p6     p7     p8   p9   p10      p11
//             amp     pch    mrate  mdpth  mrfn mdfn portdev  portfn
i 1 0 2.0 .458 9.08  110  0.40 4 4 -0.09 4
i 1 3 0.8 .458 11.10 624  0.40 5 5 0.00  3
i 1 5 0.8 .158 8.09  624  0.40 5 5 -0.25 2
i 1 7 0.7 .197 9.02  836  0.40 5 5 -0.08 2
i 1 9 1.0 .252 9.03  1642 0.40 5 5 0.34  2
e
</CsScore>
</CsoundSynthesizer>
