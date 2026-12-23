<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgefig330-modern.csd: Risset: Ring Modulation
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, 7, 0, 10, 1, 44, 1, 20, -1, 44, -1, 10, 0)

// ;; ring-modulation instrument based on risset ;;; figure 3.30 from dodge & jerse, p.98

instr 1
  amp1:k = linseg:k(0, p3 / 2, p4, p3 / 2, 0)
  freq1:k = p5
  sig1:a = oscil:a(amp1, freq1, 1)
  amp2:k = p6
  freq2:k = p7
  sig2:a = oscil:a(amp2, freq2, 2)
  aout:a = sig1 * sig2
  outall aout / 5461
endin
</CsInstruments>
<CsScore>
// inst start length kamp1 kfreq1 kamp2 kfreq2 ;p1 p2 p3 p4 p5 p6 p7

i 1 0.00 2.745 25 395 23 272
i 1 2.41 3.242 38 387 37 178
i 1 6.07 5.702 52 363 24 268
i 1 5.88 3.316 27 310 28 223
i 1 8.85 5.094 27 372 23 572
i 1 9.15 9.144 43 489 48 325

e
</CsScore>
</CsoundSynthesizer>
