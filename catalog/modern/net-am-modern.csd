<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-am-modern.csd: Amplitude Modulation with Portamento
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
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 513, .001)
Tab6@global:i = ftgen(6, 0, 8192, 10, 1)
Tab7@global:i = ftgen(7, 0, 513, 5, .001, 62, .9, 150, .65, 200, .97, 51, .78, 50, 1)
Tab8@global:i = ftgen(8, 0, 513, 5, .5, 163, .39, 200, .97, 150, .61)
Tab9@global:i = ftgen(9, 0, 513, 7, 0, 105, .4, 31, .25, 105, .65, 31, .50, 105, .90, 31, .75, 105, 1)

// amplitude modulation   orchestra
// p3 = duration           p4 = amplitude
// p5 = pitch in CPS       p6 = rate of modulation
// p7 = modulation depth % p8 = function for mod rate
// p9 = function for mod depth
// p10 = function for portamento
// functions
// F1 = sine wave         F2 = linear rise
// F3 = linear fall       F4 = exponential rise
// F5 = exponential fall  F6 = sine wave for buzz
// F7 = modulation rates  F8 = modulation depths

instr 1
  // portamento
  ipitch:i = (p5)
  dist:i = (sr * 0.4) - ipitch
  change:k = oscil1(0.0, dist, p3, p10)
  kline:k = change + ipitch
  // amplitude modulation
  ampfac:i = (p4) * (p7)
  tsamp:k = oscil1(0.41, ampfac, (p3), (p9))
  stfrq:k = oscil1(0.38, (p6), (p3), (p8))
  trem:k = oscil:k(tsamp, stfrq, 1)
  amp:k = (p4) + trem
  // main instrument design
  knh:k = int((sr * 0.42) / kline)
  srce:a = buzz(amp, kline, knh, 6)
  main:a = reson(srce, 12000, 8000, 1)
  snd:a = balance(main, srce)
  sig:a = envlpx:a(snd, 0.1, p3, 0.01, 2, 1.001, 0.01)
  outall sig
endin
</CsInstruments>
<CsScore>
// AMPLITUDE MODULATION SCORE FILE
// SINE WAVE
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL FALL
// FUNCTION FOR BUZZ UNIT
// FUNCTION FOR MODULATOR RATE
// FUNCTION FOR MODULATOR DEPTH
// FUNCTION FOR PORTAMENTO

// INSTRUMENT CARDS

i 1 0.00 4.50 .198 8000 6000 0.3 7 8 9
s
i 1 0.00 4.50 .198 3000  10000 0.3 7 8 9
i 1 2.53 4.50 .198 8000  10000 1.0 7 8 9
i 1 4.05 4.50 .198 9000  10000 0.3 7 8 9
i 1 4.97 4.50 .198 10000 10000 1.0 7 8 9
s
i 1 0.00 4.50 .198 4000 3200 1.0 7 8 9
s
i 1 0.00 4.50 .198 1000 8000 1.0 7 8 9
e
</CsScore>
</CsoundSynthesizer>
