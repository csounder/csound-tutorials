<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-tootp2-modern.csd: Toot with FM and Chorus
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 4, 2, 20, 1, 100, .7, 500, .5, 400, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 4, 1.5, 20, .8, 200, .33, 600, 0, 200, 2)

// toot1.orc

instr 1
  env:k = oscil:k(p4, 1 / p3, 2)          // p4=max, p3=note dur
  ven:k = oscil:k(p6, 1 / p3, 3)          // p6=max
  pen:k = line:k(p8, p3, p9)              // p8,p9=start/stop line lvl
  klfo:k = oscil:k(p10, p11, 1)           // p10=chorus detune p11=chorus freq
  mod:a = oscil:a(ven, p7 + pen, 1)       // p7=modf
  a1:a = oscil:a(env, p5 + pen + mod, 1)  // p5=note freq
  a2:a = oscil:a(p12 * env, p5 + pen + mod + klfo, 1)
  outall a1 + a2
endin
</CsInstruments>
<CsScore>
// p3=notedur p4=noteamp p5=notefreq p6=modamp p7=modf
// p8,p9=line levels
// FUNCTIONS

// NOTE LIST
// P1 p2 p3 p4     p5   p6      p7   p8  p9
i 1 0 3 .305 880 10000 1000 0 -100  5 10 1
i 1 2 6 .305 550 10000 1000 0 -1000 5 6  1

e
</CsScore>
</CsoundSynthesizer>
