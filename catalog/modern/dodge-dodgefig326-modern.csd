<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgefig326-modern.csd: Risset Drum, Half a Second
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 5, 1, 128, .004)
Tab2@global:i = ftgen(2, 0, 128, 5, 1, 128, .00012)
Tab3@global:i = ftgen(3, 0, 8192, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1.5, 0, 0, 0, 0, 0, 2, 1.5)
Tab4@global:i = ftgen(4, 0, 8192, 10, 1)

// ;; drum instrument based on risset
// ;; figure 3.26 from dodge & jerse, p.93

instr 1
  amp:k = p4
  freq:k = p5

  ka1:k = amp / 2
  kf1:k = 1 / p3
  amp1:k = oscil:k(ka1, kf1, 2)
  krand:k = randi:k(amp1, 400)
  sig1:a = oscil:a(krand, 500, 4)

  ka2:k = amp / 6
  kf2:k = 1 / p3
  amp2:k = oscil:k(ka2, kf2, 2)
  sig2:a = oscil:a(amp2, freq / 10, 3)

  ka3:k = amp / 2.5
  kf3:k = 1 / p3
  amp3:k = oscil:k(ka3, kf3, 1)
  sig3:a = oscil:a(amp3, freq, 4)

  aout:a = sig1 + sig2 + sig3
  outall aout
endin
</CsInstruments>
<CsScore>
// SCORE FOR FIGURE 3.26

// p1 p2 p3 p4 p5
//INST START LENGTH AMP  FREQ
i 1    0.00  0.50   .458 190

e
</CsScore>
</CsoundSynthesizer>
