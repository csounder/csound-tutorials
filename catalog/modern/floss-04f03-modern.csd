<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04f03-modern.csd: Order Falls Apart
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gWave@global:i = ftgen(0, 0, 2^10, 10, 1, 1 / 2, 1 / 4, 1 / 8, 1 / 16, 1 / 32, 1 / 64)

instr 1                                                 // grain generating instrument
  Rate:k = p4
  Trig:k = metro(Rate)                                  // a trigger to generate grains
  Dur:k = p5
  Form:k = p6
  // note delay time (p2) is defined using a random function
  // beginning with no randomization but then gradually increasing
  DelayRange:k = transeg:k(0, 1, 0, 0, p3 - 1, 4, 0.03)
  kDelay:k = gauss:k(DelayRange)
  // p1 p2 p3   p4
  schedkwhen Trig, 0, 0, 3, abs(kDelay), Dur, Form      // trigger a note (grain) in instr 3
endin

instr 2                                                 // grain generating instrument
  Rate:k = p4
  Trig:k = metro(Rate)                                  // a trigger to generate grains
  Dur:k = p5
  // formant frequency (p4) is multiplied by a random function
  // beginning with no randomization but then gradually increasing
  Form:k = p6
  FormOSRange:k = transeg:k(0, 1, 0, 0, p3 - 1, 2, 12)  // range defined in semitones
  FormOS:k = gauss:k(FormOSRange)
  // p1 p2 p3   p4
  schedkwhen Trig, 0, 0, 3, 0, Dur, Form * semitone(FormOS) // trigger a note (grain) in instr 3
endin

instr 3                                                 // grain sounding instrument
  Form:i = p4
  Env:a = linseg:a(0, 0.005, 0.2, p3 - 0.01, 0.2, 0.005, 0)
  Sig:a = poscil:a(Env, Form, gWave)
  outall Sig
endin
</CsInstruments>
<CsScore>
// p4 = rate
// p5 = duration
// p6 = formant
//p1 p2   p3 p4  p5   p6
i 1  0    12 200 0.02 400
i 2  12.5 12 200 0.02 400
e
</CsScore>
</CsoundSynthesizer>
