<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week3_1-modern.csd: Lesson 3: Vibrato
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // FUNCTION TABLE (GEN 10) TO GENERATE A SIMPLE SINE WAVE

instr 1

  var:i = 10000               // ivar SET TO 10000
  cps:i = cpspch(p5)          // icps SET TO CPS VALUE OF PITCH
  vib:i = cps * 0.01          // ivib (VIBRATO SPEED) IS SET TO 1/100 OF CPS
  env:k = linseg:k(1, p3, 0)  // ramp from 1 to 0 in duration p3
  env = env * var             // scale the amplitude of the envelope
  sig:a = oscil:a(env, cps, 1) // sine wave oscilator
  outall sig / 11703          // output

endin
</CsInstruments>
<CsScore>
//       st      dur     --      pitch

i 1 0 2 0 8.00  // MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
