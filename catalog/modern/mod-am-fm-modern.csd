<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-am-fm-modern.csd: FM with Amplitude Modulation
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, 90)
Tab37@global:i = ftgen(37, 0, 1024, -12, 40)  // Bessel function-defined from 0 to 40

instr 208
  dur:i = p3
  amp:i = p4
  carfrq:i = p5
  modfrq:i = p6
  env:a = expseg:a(0.01, dur * 0.1, amp, dur * 0.8, amp * 0.75, dur * 0.1, 0.01)
  i1:i = p7 * modfrq                      // p7=mod. index start
  i2:i = p8 * modfrq                      // p8=mod. index end
  dev:a = line:a(i1, dur, i2)             // modulation frequency
  index:a = line:a(p7, dur, p8)           // modulation index
  // r value envelope: p9-p10 = exp. partial strength parameter start and end
  ar:a = linseg:a(1, 0.1, p9, p3 - 0.2, p10, 0.1, 1)
  mp1:a = (index * (ar + (1 / ar))) / 2
  afmod:a = oscili:a(mp1, modfrq, 1)      // FM modulator (sine)
  atab:a = (index * (ar - (1 / ar))) / 2  // index to table
  look:a = tablei:a(atab, 37)             // table lookup to GEN12
  amod:a = oscili:a(atab, dev, 2)         // AM modulator (cosine)
  amod = (exp(look + amod)) * env
  car:a = oscili:a(amod, afmod + carfrq, 1) // afm (carrier)
  sig:a = balance(car, env)
  outall sig / 32768
endin
</CsInstruments>
<CsScore>
i 208 0 2  3000 800  800 1  6 .1 2
i 208 + .  .    1900 147 8  1 4  .2
i 208 . .  .    1100 380 2  9 .5 2
i 208 . 10 .    100  100 11 3 .2 5
s
i 208 0 1  3000 200 100 1 6 .1 2
i 208 + .  <    <   <   < < <  <
i 208 + .  .    <   <   < < <  <
i 208 + .  .    <   <   < < <  <
i 208 + .  .    <   <   < < <  <
i 208 + .  .    <   <   < < <  <
i 208 + .  .    <   <   < < <  <
i 208 + 10 5000 800 800 9 1 .9 6
s
i 208 0 11 1000 50   51  1  6 .1 2
i 208 1 9  500  700  401 1  6 .1 2
i 208 2 8  .    900  147 8  1 4  .2
i 208 3 7  .    1100 381 2  9 .5 2
i 208 4 6  .    200  102 11 3 .2 5
i 208 5 6  .    800  803 9  1 .9 6
</CsScore>
</CsoundSynthesizer>
