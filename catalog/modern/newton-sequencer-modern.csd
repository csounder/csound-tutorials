<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// newton-sequencer-modern.csd: Sequencer Inside an Instrument
// E. G. Newton. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1025, 3, -1, 1, 5, 4, 3, 2, 2, 1)  // POLYNOMIAL
Tab3@global:i = ftgen(3, 0, 65, 8, 0, 16, 0, .1, 0, 15.9, 1, 15.9, 0, .1, 0, 16, 0)  // HUMP WITH GAP
Tab4@global:i = ftgen(4, 0, 256, 7, 1, 256, 1)  // LINE ACROSS
Tab5@global:i = ftgen(5, 0, 256, 7, 0, 20, 1, 36, 0.5, 100, 0, 100, 0)  // ADSR
Tab6@global:i = ftgen(6, 0, 256, 7, 0, 5, 1, 36, 0.5, 100, 0, 115, 0)  // HARD ADSR
Tab7@global:i = ftgen(7, 0, 1024, 19, .5, 1, 270, 1)  // SIGMOID RISE FOR ATTACK
Tab8@global:i = ftgen(8, 0, 16, -2, 1, 1.1, 4)
Tab9@global:i = ftgen(9, 0, 16, -2, 80, 65, 50)
Tab10@global:i = ftgen(10, 0, 16, -2, 1, 2.5, 1.5)
Tab11@global:i = ftgen(11, 0, 16, -2, 4, 3)
Tab12@global:i = ftgen(12, 0, 16, -2, 300, 800, 500)
Tab30@global:i = ftgen(30, 0, 16, -2, 0.1)
Tab31@global:i = ftgen(31, 0, 16, -2, 1000, 2000, 3000)
Tab32@global:i = ftgen(32, 0, 16, -2, 8000, 2000, 3000, 4000)
Tab33@global:i = ftgen(33, 0, 16, -2, 0.8, 0.9, 4)
Tab34@global:i = ftgen(34, 0, 16, -2, 1000, 500, 2000, 500, 3000, 500, 4000, 500)
Tab35@global:i = ftgen(35, 0, 16, -2, 0.25, 0.25, 0.1)
Tab36@global:i = ftgen(36, 0, 16, -2, 5, 2.5, 1)
Tab37@global:i = ftgen(37, 0, 16, -2, 0.3)
Tab38@global:i = ftgen(38, 0, 16, -2, 1, 2, 3, 4)

// from: e.g.newton@iti.salford.ac.uk
// here is a csound example i wrote a fe days ago to allow note patterns to be
// generated from within csound. it uses F2 to store parameter lists which are
// then transfered into settings for pitch, duration volume and gating speed.
// it is a stripped down version of a composition i produced using sampled
// sounds as well, so please stick with it if it sounds to empty! i apologise
// for lack of any musical knowledge, it is the sequencing it is
// demonstrating. feel free to change the code, and if you have any examples
// along similar lines please send. anyway here it is, i hope it works...

// orchestra

gmult@global:i = 3
// i always set volumes too low so this boosts everything

instr 8
  fade:k = line:k(p17, p3, p18)
  kgoto reset                 // transfer past counter init on passes
  kc1:k = 0                   // init counters
  kc2:k = 0                   // init counters
  kc3:k = 0                   // init counters
  kc4:k = 0                   // init counters
reset:
  rfr:k = table:k(kc1, p5)    // read freq counter position
  rvol:k = table:k(kc2, p7)   // use GEN02
  dur:k = table:k(kc3, p9)
  misc:k = table:k(kc4, p11)
  kphs:k = phasor:k(1 / dur)  // kphs goes from 0>1 over note
  if (kphs < 0.998) goto process // goto process if in note, else..
  kc1 = kc1 + 1               // add one to counter
  kc1 = (kc1 < p6 ? kc1 : 0)  // if counter past last, reset
  kc2 = kc2 + 1
  kc2 = (kc2 < p8 ? kc2 : 0)
  kc3 = kc3 + 1
  kc3 = (kc3 < p10 ? kc3 : 0)
  kc4 = kc4 + 1
  kc4 = (kc4 < p12 ? kc4 : 0)
  reinit reset                // reinit all oscils etc
process:
  // NORMAL INSTRUMENT. p3 ref > kdur

  gatea:a = oscil:a(1, misc, p16)
  sig:a = buzz(1, 100, 150, 1)
  freq:k = oscil:k(1, 1 / dur, p6)
  kcf:k = rfr + (freq * rfr)
  filt:a = reson(sig, kcf, 35)
  sig = balance(filt, sig)
  rvol = ampdbfs(rvol - 90)
  sig = sig * gatea * rvol * fade * p4
  outall sig * gmult
endin
</CsInstruments>
<CsScore>
// Score

// A 0 0 50 ; used for skipping thru when testing

//  rel    ffn,seq  vfn,seq  dfn,seq  gfn,seq envfn freqfn gatefn
ABfade
i 8 0    60 3   12 3 9 2 10 2 11 2 0 2 7 5 0.4 1
i 8 10   15 1   31 3 9 2 30 1 11 2 0 2 7 5 0   0.5
i 8 25   5  2   32 4 9 2 30 1 11 2 0 2 7 1 0   0.4
i 8 30   15 1.5 31 3 9 2 30 1 10 3 0 2 7 5 0.4 0.1
i 8 60   20 3   12 3 9 2 10 2 11 2 0 2 7 5 1   0.3
i 8 55   30 0.4 32 4 9 2 30 1 11 2 0 2 7 7 0.6 0
i 8 75   30 0.4 12 4 9 2 30 1 33 3 0 2 1 6 0.4 0.2
i 8 75.5 30 .4  31 4 9 2 30 1 33 3 0 2 1 6 0.3 0
i 8 95   40 1   34 8 9 3 35 3 33 3 0 2 1 1 0.1 0.4
i 8 95   50 1   34 8 9 3 36 3 33 3 0 2 1 1 0.2 0.4
e
</CsScore>
</CsoundSynthesizer>
