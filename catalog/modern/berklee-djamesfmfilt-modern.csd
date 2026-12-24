<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-djamesfmfilt-modern.csd: FM through Two Resonators
// David James. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)
Tab3@global:i = ftgen(3, 0, 512, 7, .5, 512, .5)
Tab4@global:i = ftgen(4, 0, 513, 7, 1, 512, 0, 1, 0)
Tab5@global:i = ftgen(5, 0, 513, 7, 0, 512, 1, 1, 1)
Tab6@global:i = ftgen(6, 0, 513, 7, 1, 256, 0, 256, 1, 1, 1)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 256, 1, 256, 0, 1, 0)
Tab8@global:i = ftgen(8, 0, 513, 7, .5, 63, .95, 50, 0, 50, .3, 50, .85, 50, .80, 50, .03, 50, 1, 50, .12, 50, .10, 50, .5)
Tab9@global:i = ftgen(9, 0, 513, 7, .5, 63, .95, 50, .02, 50, .3, 50, .85, 50, .80, 50, .06, 50, .98, 50, .03, 50, .10, 50, .5)

// FM filter orchestra
// p3  = duration
// p4  = amplitude
// p5  = pitch in PCH
// p6  = starting mod to car ratio
// p7  = ending mod to car ratio
// p8  = function number for ratio change
// p9  = starting index level
// p10 = ending index level
// p11 = function number for ratio change
// p12 = starting center frequency
// p13 = ending center freq
// p14 = function number for cf change
// p15 = starting band width
// p16 = ending band width
// p17 = function number for bw change

instr 1
  pitch1:i = cpspch(p5)
  pitch2:i = pitch1 * 1.001
  pitch3:i = pitch1 * 0.998
  modbase:i = (p6 <= p7 ? p6 : p7)
  modmax:i = (p6 <= p7 ? p7 : p6)
  ndxbase:i = (p9 <= p10 ? p9 : p10)
  ndxmax:i = (p9 <= p10 ? p10 : p9)
  modchg:k = oscil1i(0.00, (modmax - modbase), p3, p8)
  mod:k = modbase + modchg
  ndxchg:k = oscil1i(0.00, (ndxmax - ndxbase), p3, p11)
  ndx:k = ndxbase + ndxchg
  fm1:a = foscili((p4 * 0.45), pitch1, 1, mod, ndx, 1)
  fm2:a = foscili((p4 * 0.35), pitch2, 1, mod, ndx, 1)
  fm3:a = foscili((p4 * 0.32), pitch3, 1, mod, ndx, 1)
  fmttl:a = fm1 + fm2 + fm3
  osc1:a = oscil:a((p4 * 0.45), pitch1, 1)
  osc2:a = oscil:a((p4 * 0.35), pitch2, 1)
  osc3:a = oscil:a((p4 * 0.32), pitch3, 1)
  oscttl:a = osc1 + osc2 + osc3
  afm:a = fmttl - oscttl
  // print     ipitch1,ipitch2,ipitch3
  // print     imodbase,imodmax,indxbase,indxmax
  cfbase:i = (p12 <= p13 ? p12 : p13)
  cfmax:i = (p12 <= p13 ? p13 : p12)
  cfchg:k = oscil1i(0.00, (cfmax - cfbase), p3, p14)
  kcf:k = cfbase + cfchg
  bwbase:i = (p15 <= p16 ? p15 : p16)
  bwmax:i = (p15 <= p16 ? p16 : p15)
  bwchg:k = oscil1i(0.00, (bwmax - bwbase), p3, p17)
  kbw:k = bwbase + bwchg
  flt1:a = reson(afm, kcf, kbw, 1)
  flt2:a = reson(afm, (kcf * 0.9), (kbw * 1.11), 1)
  bal:a = balance((flt1 + flt2), afm)
  sig:a = envlpx:a(bal, 0.2, p3, (p3 * 0.39), 5, 1, 0.01)
  outall sig
endin
</CsInstruments>
<CsScore>
// FM FILTER SCORE
// FUNCTIONS
// SINE WAVE
// EVERYTHING
// HALF
// LINEAR FALL
// LINEAR RISE
// FALL THEN RISE
// RISE THEN FALL
// ALL OVER THE PLACE
// ALSO ALL OVER THE PLACE
// Instrument Cards
// i s dr amp pch 6-8=m/c-s,e,f# 9-11=il-s,e,f# 12-14=cf-s,e,f#15-17=bw-s,e,f#
//p1 p2   p3   p4   p5   p6 p7 p8 p9 10 11 p12  13   14 15  16  17
i 1  0.00 4.00 .124 7.00 1  2  5  1  16 5  1000 3000 3  100 400 6
i 1  2.00 1.00 .148 6.10 9  1  5  1  9  5  3000 5000 1  400 100 5
s
i 1 0.00 4.00 .124 7.00 1 2 5 1 16 5 1000 3000 3 100 400 6
i 1 2.00 1.00 .148 6.10 9 1 5 1 9  5 3000 5000 1 400 100 5
s
i 1 0.00  4.00  .124  7.00 1  2  5 1 16 5 1000 3000 3 100  400 6
i 1 2.00  1.00  .148  6.10 9  1  5 1 9  5 3000 5000 1 400  100 5
i 1 4.00  2.00  .161  5.09 7  17 3 3 1  9 4000 2000 2 500  300 1
i 1 4.50  3.00  .167  8.09 2  14 2 2 8  4 7000 3000 3 900  200 4
i 1 5.00  1.00  .173  7.04 5  3  1 5 5  5 9000 1000 5 1400 500 5
i 1 5.50  2.00  .088  6.07 3  8  1 8 3  9 4000 2000 8 2300 700 9
i 1 6.00  4.00  .0896 5.09 8  5  2 5 2  8 5000 3000 3 900  200 4
i 1 4.00  6.00  .161  7.09 5  3  3 2 1  1 1100 5000 5 1200 900 5
i 1 8.00  4.00  .124  8.09 3  2  5 3 2  9 5000 8000 2 300  700 6
i 1 11.00 4.00  .0494 6.01 14 1  5 7 5  2 1000 5000 5 600  500 5
i 1 12.00 5.00  .0742 7.00 13 1  3 3 8  5 4000 8000 8 300  300 4
i 1 13.00 3.00  .124  5.10 8  1  2 5 3  7 5000 3000 3 300  200 1
i 1 14.00 8.00  .0989 6.09 5  1  1 6 14 2 1000 5000 4 600  500 3
i 1 15.00 13.00 .0927 7.04 3  1  1 3 17 6 8000 2000 5 100  700 4
i 1 16.00 21.00 .0897 4.09 2  1  4 5 11 4 1000 3000 6 100  200 7
i 1 17.00 8.00  .173  6.04 3  1  1 3 14 6 1000 2000 5 100  700 4
i 1 18.00 13.00 .161  4.09 2  1  4 5 17 4 1000 3000 6 100  200 7
i 1 20.00 13.00 .0927 5.04 3  1  1 3 17 6 500  2000 5 100  700 4
i 1 23.00 21.00 .0897 3.09 2  1  5 5 9  4 1000 3000 6 100  200 7
i 1 30.00 4.00  .124  6.09 1  2  5 1 16 5 1000 3000 3 100  400 6
i 1 32.00 1.00  .148  6.07 9  1  5 1 9  5 3000 5000 1 400  100 5
s
e
</CsScore>
</CsoundSynthesizer>
