<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgefig325-modern.csd: Noise Bands by Ring Modulation
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE

// ;; generation of noise bands by ring modulation ;;; figure 3.25 from dodge & jerse, p.92

instr 1
  ramp:k = linseg:k(0, p3 / 2, p4, p3 / 2, 0)
  rcps:k = p5 * 0.05
  amp:k = randi:k(ramp, rcps)
  freq:k = p5
  osc:a = oscil:a(amp, freq, 1)
  aout:a = osc
  outall aout
endin
</CsInstruments>
<CsScore>
// SCORE FOR DODGE FIGURE 3.25

// p1   p2    p3     p4    p5
//INST START LENGTH AMP  FREQ
i 1    0.00  1.00   .458 300

e
</CsScore>
</CsoundSynthesizer>
