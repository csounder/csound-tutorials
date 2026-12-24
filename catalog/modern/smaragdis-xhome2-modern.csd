<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-xhome2-modern.csd: Homework: Modulated Modulator
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 4, 2, 20, 1, 100, .7, 500, .5, 400, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 4, 1.5, 20, .8, 200, .33, 600, 0, 200, 2)
Tab4@global:i = ftgen(4, 0, 1024, 7, 1, 74, 0, 950, 0)

// TOOT1.orc

instr 1

  freq:i = cpspch(p5)
  modrat:i = freq * 100 / 88

  env:k = oscil:k(p4, 1 / p3, 2)
  men:k = oscil:k(p6, 1 / p3, 3)
  peg:k = oscil:k(p7, 1 / p3, 4)
  klfo:k = oscil:k(p10, p11, 1)
  vib:k = oscil:k(p8, p9 + men, 1)

  a2mod:a = oscil:a(p14 * men, p13 * modrat, 1)
  mod:a = oscil:a(men, modrat + a2mod, 1)
  a1:a = oscil:a(env, freq + mod + peg + vib, 1)
  a2:a = oscil:a(p12 * env, freq + mod + klfo + peg + vib, 1)
  outall a1 + a2
endin

// p4=aamp p5=afreq p6=mamp p7=pamp p8=vamp p9=vfreq
// p10=champ p11=chfreq p12=chmix p13=m2amp
</CsInstruments>
<CsScore>
t 0 120

// FUNCTIONS
// NOTE LIST
// P1  p2   p3   p4        p5     p6  p7    p8 p9

i 1 0   1.7 .305 9.00 10000 -200 5 2 5 6 1 1.2 .3
i 1 1.5 .7  .305 8.07 10000 -200 5 2 5 6 1 1.2 .3
i 1 2   .7  .305 8.06 10000 -200 5 2 5 6 1 1.2 .3
i 1 2.5 .7  .305 8.07 10000 -200 5 2 5 6 1 1.2 .3
i 1 3   1.7 .305 8.08 10000 -200 5 2 5 6 1 1.2 .3
i 1 4.5 1.7 .305 8.07 10000 -200 5 2 5 6 1 1.2 .3
i 1 7.5 1.7 .305 8.07 10000 -200 5 2 5 6 1 1.2 .3
i 1 9   1.7 .305 9.00 10000 -200 5 2 5 6 1 1.2 .3
i 1 12  10  .305 8.01 10000 -200 5 2 5 6 1 1.2 .3
e
</CsScore>
</CsoundSynthesizer>
