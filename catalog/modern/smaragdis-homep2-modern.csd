<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-homep2-modern.csd: Homework: Pitch, Vibrato and Glide
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 124, 1, 500, .9, 400, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 124, 1, 500, 0, 400, 1)

// TOOT1.orc

instr 1
  env:k = oscil:k(p4, 1 / p3, 2)          // p4 = max, p3 = note dur
  ven:k = oscil:k(p6, 1 / p3, 3)          // p6 = max
  vib:k = oscil:k(ven, p7, 1)             // p6 = vib depth, p7 = vib speed
  pen:k = line:k(p8, p3, p9)              // p8,p9 = START/STOP LINE lvl
  a1:a = oscil:a(env, p5 + pen + vib, 1)  // p5 = note freq
  outall a1
endin
</CsInstruments>
<CsScore>
// p3 = notedur   p4 = noteamp   p5 = notefreq   p6 = vibamp   p7 = vibspeed
// p8,p9 = line levels

// FUNCTIONS

// NOTE LIST
i 1 0 6 .854 440 5000 10 0 -1000

e
</CsScore>
</CsoundSynthesizer>
