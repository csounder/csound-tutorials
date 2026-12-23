<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-sequencer-modern.csd: One-Instrument Step Sequencer
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 08.00, 08.03, 08.07, 08.07, 08.07, 08.03, 08.00, 07.00)  // Pitches
Tab2@global:i = ftgen(2, 0, 8, -2, 07.03, 07.02, 07.00, 07.07, 07.05, 07.03, 07.02, 06.07)  // Pitches
Tab3@global:i = ftgen(3, 0, 1024, -5, .001, 14, 1, 1010, .001)  // Exponential Env
Tab5@global:i = ftgen(5, 0, 1024, -5, .001, 12, 1, 1000, 1, 12, .001)  // VCA Env
Tab8@global:i = ftgen(8, 0, 1024, 7, 0, 512, 1, 0, -1, 512, 0)

instr 1           // Sequencer: 2*VCOs, 'Moog'VCF, VCA, Env.

  levl:i = p4     // Output level
  tabl1:i = p5    // Pitch table
  mult:i = p6     // Pitch multiplier
  det:i = p7 / 2  // VCO detune
  ivcf:i = p8     // VCF cut-off frequency

  k1:k = phasor:k(1 / p3)
  k2:k = table:k(k1, tabl1, 1)
  env1:k = oscil:k(1, 8 / p3, 3)
  env2:k = oscil:k(1, 8 / p3, 5)
  kf:k = env1 * ivcf
  vco1:a = oscil:a(0.5, cpspch(k2) * mult - det, 8, -1)
  avco2:a = oscil:a(0.5, cpspch(k2) * mult + det, 8, -1)
  vcos:a = vco1 + avco2
  avcf:a = moogvcf(vcos, kf, 0.1)
  outall avcf * levl * env2

endin
</CsInstruments>
<CsScore>
// f3 0 1024 -7 0 14 1 1010 0 ; Linear Env

//  Strt Leng Levl Table Freq* Detun Cut-Off
i 1 0.00 1.00 0.75 2     1     1.00  4000
i 1 +    .    .    .     .     .     .
i 1 0.00 2.00 0.50 1     1     2.00  2000
e
</CsScore>
</CsoundSynthesizer>
