<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-class4-modern.csd: Class 4: One Large Instrument
// Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // USE GEN10 TO COMPUTE A SINE WAVE

instr 1
  sweep:k = expseg:k(p11, p3 / 3, p12, p3 / 3, p13, p3 / 3, p14)
  k1:k = linen:k(p4, p6, p3, p7)
  k2:k = linseg:k(0, 2, 6, 1, 3)
  k3:k = linen:k(0.00458, p6, p3, p7)
  a1:a = foscil(k1, p5, p9, p8, k2, 1)
  a2:a = pluck(p4, p17, p17, 0, 3)
  a3:a = rand:a(k3)
  filt:a = reson(a3 * 0.1, sweep, p10)
  sig:a = a1 + a2 + filt
  a4:a = comb(sig, p15, p16)
  outall a4 * 0.6
endin
</CsInstruments>
<CsScore>
// Class4.sco

t 0 60 3 40
// instr(p1) start(p2) dur(p3) amp(p4) freq(p5) attk(p6) rel(p7) mod(p8) car(p9) bwdth(p10) frq1(p11) freq2(p12) freq3(p13) freq4(p14) rvt(p15) Lpt(p16) plfrq(p17)
i 1 0 1.25 .229 493.9 .05 .8 .71 1 15 3500 500 5000 100 1.5 .05 50
i 1 1 1.25 . 311.1 .05 .8 .81 1 17.5 3000 600 5500 100 1.5 .045 .
i 1 2 1.25 . 466.2 .05 .8 .61 1 20 2500 700 6000 100 1.5 .04 .
i 1 3 6 .122 440 .05 1 .51 1 25 2000 800 5500 100 7 .035 .
i 1 5 .45 .153 . 0 .5 1 1 . . . . . .45 . 311.1
i 1 5.5 . . . 0 . 1 1 . . . . . . . 440
i 1 6 . . . 0 . 1 1 . . . . . . . 622.2
i 1 7 . .0916 . 0 . 1 1 . . . . . . . 440
i 1 7.05 . . . 0 . 1 1 . . . . . . . 311.1

e  // INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
