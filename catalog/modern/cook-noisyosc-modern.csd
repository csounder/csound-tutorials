<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-noisyosc-modern.csd: Noisy Oscillator
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1, 0, 0, 0, .5)
Tab2@global:i = ftgen(2, 0, 8193, 10, 1)

instr 1  // Noisy Oscillator?

  leng:i = p3
  levl:i = p4
  ipitch:i = cpspch(p5)
  offst:i = p6

  a1:a = oscil:a(1, ipitch + offst, 1)
  a2:a = oscil:a(1, ipitch, 1)
  tablew a1, a2, 1, 1, 0, 2
  a3:a = tablei:a(a1, 1, 1, 0, 1)
  outall (a3 * levl)*0.24

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Pitch Offset
i 1 0.00 2.00 0.80 06.00 0.0625
e
</CsScore>
</CsoundSynthesizer>
