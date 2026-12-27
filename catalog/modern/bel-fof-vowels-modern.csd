<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-fof-vowels-modern.csd: Random Vowels
// Russell Pinkston. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 19, .5, .5, 270, .5)
Tab3@global:i = ftgen(3, 0, 513, 7, 0, 513, 1)

// FOF demo instrument for varying vowels. Vowel data is stored in
// a table this time. Linsegs are used to interpolate between the
// successive formant frequencies, amplitudes, and band widths.
// Up to 5 vowel formants can be passed through per note. If less
// than 5 vowel formants will be used, be sure the durations of the
// vowels add to at least p3 seconds. Otherwise, the linsegs will
// continue to interpolate in whatever direction they were last
// headed!
// RP
instr 2                    // variable vowels
  dur:i = p3               // overall duration
  igain:i = p4             // gain factor
  basedb:i = dbamp(32767)  // max amp for 16-bit - use as 0dB reference
  ifund:i = cpspch(p5)
  vibdel:i = p6
  vibwth:i = p7
  vibrte:i = p8
  vfn:i = p9               // vowel formant data function
  rise:i = p10             // global env settings
  decay:i = p11
  vow1:i = p12             // number of 1st vowel
  dur1:i = p13             // duration until 2nd vowel
  vow2:i = p14             // number of 2nd vowel
  dur2:i = p15             // duration until 3rd vowel
  vow3:i = p16             // number of 3rd vowel
  dur3:i = p17             // etc.
  vow4:i = p18
  dur4:i = p19
  vow5:i = p20
  oct:i = p21
  olaps:i = (p22 == 0 ? 20 : p22) // default to 20 overlaps
  olaps = 20
  ndex1:i = 18 * (vow1 - 1)
  ndex2:i = 18 * (vow2 - 1)
  ndex3:i = 18 * (vow3 - 1)
  ndex4:i = 18 * (vow4 - 1)
  ndex5:i = 18 * (vow5 - 1)
  fmt11:i = table:i(ndex1, vfn)
  amp11:i = table:i(ndex1 + 1, vfn)
  bw11:i = table:i(ndex1 + 2, vfn)
  fmt12:i = table:i(ndex1 + 3, vfn)
  amp12:i = table:i(ndex1 + 4, vfn)
  bw12:i = table:i(ndex1 + 5, vfn)
  fmt13:i = table:i(ndex1 + 6, vfn)
  amp13:i = table:i(ndex1 + 7, vfn)
  bw13:i = table:i(ndex1 + 8, vfn)
  fmt14:i = table:i(ndex1 + 9, vfn)
  amp14:i = table:i(ndex1 + 10, vfn)
  bw14:i = table:i(ndex1 + 11, vfn)
  fmt15:i = table:i(ndex1 + 12, vfn)
  amp15:i = table:i(ndex1 + 13, vfn)
  bw15:i = table:i(ndex1 + 14, vfn)
  lrise1:i = table:i(ndex1 + 15, vfn)
  ldur1:i = table:i(ndex1 + 16, vfn)
  ldec1:i = table:i(ndex1 + 17, vfn)
  fmt21:i = table:i(ndex2, vfn)
  amp21:i = table:i(ndex2 + 1, vfn)
  bw21:i = table:i(ndex2 + 2, vfn)
  fmt22:i = table:i(ndex2 + 3, vfn)
  amp22:i = table:i(ndex2 + 4, vfn)
  bw22:i = table:i(ndex2 + 5, vfn)
  fmt23:i = table:i(ndex2 + 6, vfn)
  amp23:i = table:i(ndex2 + 7, vfn)
  bw23:i = table:i(ndex2 + 8, vfn)
  fmt24:i = table:i(ndex2 + 9, vfn)
  amp24:i = table:i(ndex2 + 10, vfn)
  bw24:i = table:i(ndex2 + 11, vfn)
  fmt25:i = table:i(ndex2 + 12, vfn)
  amp25:i = table:i(ndex2 + 13, vfn)
  bw25:i = table:i(ndex2 + 14, vfn)
  lrise2:i = table:i(ndex2 + 15, vfn)
  ldur2:i = table:i(ndex2 + 16, vfn)
  ldec2:i = table:i(ndex2 + 17, vfn)
  fmt31:i = table:i(ndex3, vfn)
  amp31:i = table:i(ndex3 + 1, vfn)
  bw31:i = table:i(ndex3 + 2, vfn)
  fmt32:i = table:i(ndex3 + 3, vfn)
  amp32:i = table:i(ndex3 + 4, vfn)
  bw32:i = table:i(ndex3 + 5, vfn)
  fmt33:i = table:i(ndex3 + 6, vfn)
  amp33:i = table:i(ndex3 + 7, vfn)
  bw33:i = table:i(ndex3 + 8, vfn)
  fmt34:i = table:i(ndex3 + 9, vfn)
  amp34:i = table:i(ndex3 + 10, vfn)
  bw34:i = table:i(ndex3 + 11, vfn)
  fmt35:i = table:i(ndex3 + 12, vfn)
  amp35:i = table:i(ndex3 + 13, vfn)
  bw35:i = table:i(ndex3 + 14, vfn)
  lrise3:i = table:i(ndex3 + 15, vfn)
  ldur3:i = table:i(ndex3 + 16, vfn)
  ldec3:i = table:i(ndex3 + 17, vfn)
  fmt41:i = table:i(ndex4, vfn)
  amp41:i = table:i(ndex4 + 1, vfn)
  bw41:i = table:i(ndex4 + 2, vfn)
  fmt42:i = table:i(ndex4 + 3, vfn)
  amp42:i = table:i(ndex4 + 4, vfn)
  bw42:i = table:i(ndex4 + 5, vfn)
  fmt43:i = table:i(ndex4 + 6, vfn)
  amp43:i = table:i(ndex4 + 7, vfn)
  bw43:i = table:i(ndex4 + 8, vfn)
  fmt44:i = table:i(ndex4 + 9, vfn)
  amp44:i = table:i(ndex4 + 10, vfn)
  bw44:i = table:i(ndex4 + 11, vfn)
  fmt45:i = table:i(ndex4 + 12, vfn)
  amp45:i = table:i(ndex4 + 13, vfn)
  bw45:i = table:i(ndex4 + 14, vfn)
  lrise4:i = table:i(ndex4 + 15, vfn)
  ldur4:i = table:i(ndex4 + 16, vfn)
  ldec4:i = table:i(ndex4 + 17, vfn)
  fmt51:i = table:i(ndex5, vfn)
  amp51:i = table:i(ndex5 + 1, vfn)
  bw51:i = table:i(ndex5 + 2, vfn)
  fmt52:i = table:i(ndex5 + 3, vfn)
  amp52:i = table:i(ndex5 + 4, vfn)
  bw52:i = table:i(ndex5 + 5, vfn)
  fmt53:i = table:i(ndex5 + 6, vfn)
  amp53:i = table:i(ndex5 + 7, vfn)
  bw53:i = table:i(ndex5 + 8, vfn)
  fmt54:i = table:i(ndex5 + 9, vfn)
  amp54:i = table:i(ndex5 + 10, vfn)
  bw54:i = table:i(ndex5 + 11, vfn)
  fmt55:i = table:i(ndex5 + 12, vfn)
  amp55:i = table:i(ndex5 + 13, vfn)
  bw55:i = table:i(ndex5 + 14, vfn)
  lrise5:i = table:i(ndex5 + 15, vfn)
  ldur5:i = table:i(ndex5 + 16, vfn)
  ldec5:i = table:i(ndex5 + 17, vfn)
  // interpolate gradually from one vowel to the next
  form1:k = linseg:k(fmt11, dur1, fmt21, dur2, fmt31, dur3, fmt41, dur4, fmt51, 1, fmt51)
  amp1:k = linseg:k(amp11, dur1, amp21, dur2, amp31, dur3, amp41, dur4, amp51, 1, amp51)
  amp1 = ampdb(basedb + amp1)
  bw1:k = linseg:k(bw11, dur1, bw21, dur2, bw31, dur3, bw41, dur4, bw51, 1, bw51)
  form2:k = linseg:k(fmt12, dur1, fmt22, dur2, fmt32, dur3, fmt42, dur4, fmt52, 1, fmt52)
  amp2:k = linseg:k(amp12, dur1, amp22, dur2, amp32, dur3, amp42, dur4, amp52, 1, amp52)
  amp2 = ampdb(basedb + amp2)
  bw2:k = linseg:k(bw12, dur1, bw22, dur2, bw32, dur3, bw42, dur4, bw52, 1, bw52)
  form3:k = linseg:k(fmt13, dur1, fmt23, dur2, fmt33, dur3, fmt43, dur4, fmt53, 1, fmt53)
  amp3:k = linseg:k(amp13, dur1, amp23, dur2, amp33, dur3, amp43, dur4, amp53, 1, amp53)
  amp3 = ampdb(basedb + amp3)
  bw3:k = linseg:k(bw13, dur1, bw23, dur2, bw33, dur3, bw43, dur4, bw53, 1, bw53)
  form4:k = linseg:k(fmt14, dur1, fmt24, dur2, fmt34, dur3, fmt44, dur4, fmt54, 1, fmt54)
  amp4:k = linseg:k(amp14, dur1, amp24, dur2, amp34, dur3, amp44, dur4, amp54, 1, amp54)
  amp4 = ampdb(basedb + amp4)
  bw4:k = linseg:k(bw14, dur1, bw24, dur2, bw34, dur3, bw44, dur4, bw54, 1, bw54)
  form5:k = linseg:k(fmt15, dur1, fmt25, dur2, fmt35, dur3, fmt45, dur4, fmt55, 1, fmt55)
  amp5:k = linseg:k(amp15, dur1, amp25, dur2, amp35, dur3, amp45, dur4, amp55, 1, amp55)
  amp5 = ampdb(basedb + amp5)
  bw5:k = linseg:k(bw15, dur1, bw25, dur2, bw35, dur3, bw45, dur4, bw55, 1, bw55)
  // local envelope settings
  lrise:k = linseg:k(lrise1, dur1, lrise2, dur2, lrise3, dur3, lrise4, dur4, lrise5, 1, lrise5)
  ldur:k = linseg:k(ldur1, dur1, ldur2, dur2, ldur3, dur3, ldur4, dur4, ldur5, 1, ldur5)
  ldec:k = linseg:k(ldec1, dur1, ldec2, dur2, ldec3, dur3, ldec4, dur4, ldec5, 1, ldec5)
  // main envelope
  env:k = linen:k(igain, rise, dur, decay)
  vibctl:k = oscil1i(vibdel, 1, 0.25, 3) // fn3 is vib control function
  vib:k = oscili:k(vibctl * vibwth, vibctl * vibrte, 1)
  kfund:k = ifund * (1 + vib)
  ar1:a = fof(amp1, kfund, form1, oct, bw1, lrise, ldur, ldec, olaps, 1, 2, dur, 0, 1)
  ar2:a = fof(amp2, kfund, form2, oct, bw2, lrise, ldur, ldec, olaps, 1, 2, dur, 0, 1)
  ar3:a = fof(amp3, kfund, form3, oct, bw3, lrise, ldur, ldec, olaps, 1, 2, dur, 0, 1)
  ar4:a = fof(amp4, kfund, form4, oct, bw4, lrise, ldur, ldec, olaps, 1, 2, dur, 0, 1)
  ar5:a = fof(amp5, kfund, form5, oct, bw5, lrise, ldur, ldec, olaps, 1, 2, dur, 0, 1)
  outs ((ar1 + ar2 + ar3 + ar4 + ar5) * env) / 40454, ((ar1 + ar2 + ar3 + ar4 + ar5) * env) / 40454
endin
</CsInstruments>
<CsScore>
// Test score for variable vowel orchestra. RP
// generate a "sigmoid" function
// line segment for vibrato rise
// vowel formant function (18 p-fields per vowel)
f 4 0 256 -2
// 1 - male voice singing A
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
609 0 100 1000 -6 100 2450 -12 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2700 -11 100 3240 -24 100 .003 .02 .007
// 2 - male voice singing E
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
400 0 100 1700 -9 100 2300 -8 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2900 -11 100 3400 -19 100 .003 .02 .007
// 3 - male voice singing IY
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
238 0 100 1741 -20 100 2450 -16 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2900 -20 100 4000 -32 100 .003 .02 .007
// 4 - male voice singing O
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
325 0 100 700 -12 100 2550 -26 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2850 -22 100 3100 -28 100 .003 .02 .007
// 5 - male voice singing OO
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
360 0 100 750 -12 100 2400 -29 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2675 -26 100 2950 -35 100 .003 .02 .007
// 6 - male voice singing U
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
415 0 100 1400 -12 100 2200 -16 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2800 -18 100 3300 -27 100 .003 .02 .007
// 7 - male voice singing ER
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
300 0 100 1600 -14 100 2150 -12 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2700 -15 100 3100 -23 100 .003 .02 .007
// 8 - male voice singing UH
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
400 0 100 1050 -12 100 2200 -19 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
2650 -20 100 3100 -29 100 .003 .02 .007
// 9 - female voice singing A
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
650 0 100 1100 -8 100 2860 -13 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
3300 -12 100 4500 -19 100 .003 .02 .007
// 10 - female voice singing E
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
500 0 100 1750 -9 100 2450 -10 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
3350 -14 100 5000 -23 100 .003 .02 .007
// 11 - female voice singing IY
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
330 0 100 2000 -14 100 2800 -11 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
3450 -50 100 4500 -52 100 .003 .02 .007
// 12 - female voice singing O
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
400 0 100 840 -12 100 2800 -26 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
3250 -24 100 4500 -31 100 .003 .02 .007
// 13 - female voice singing OO
// fmt1 amp1 bw1 fmt2 amp2 bw2 fmt3 amp3 bw3
280 0 100 650 -18 100 2200 -48 100
// fmt4 amp4 bw4 fmt5 amp5 bw5 ilris ildur ildec
3450 -50 100 4500 -52 100 .003 .02 .007

// try a few tests
// A-E-IY-O-OO
//  st dur gain fund vibdel vibwth vibrte vowfn irise idecay
i 2 0  12  .3   8.00 .25    .0175  5      4     .1    .2
// vow1 dur1 vow2 dur2 vow3 dur3 vow4 dur4 vow5
1 3 2 3 3 3 4 3 5
// IY-E-A-O-OO
//  st dur gain fund vibdel vibwth vibrte vowfn irise idecay
i 2 +  12  .3   8.00 .25    .0175  5      4     .1    .2
// vow1 dur1 vow2 dur2 vow3 dur3 vow4 dur4 vow5
3 3 2 3 1 3 4 3 5
// OO-O-IY-E-A
//  st dur gain fund vibdel vibwth vibrte vowfn irise idecay
i 2 +  12  .3   8.00 .25    .0175  5      4     .1    .2
// vow1 dur1 vow2 dur2 vow3 dur3 vow4 dur4 vow5
5 3 4 3 3 3 2 3 1
// E-IY-A-O-OO
//  st dur gain fund vibdel vibwth vibrte vowfn irise idecay
i 2 +  12  .3   8.00 .25    .0175  5      4     .1    .2
// vow1 dur1 vow2 dur2 vow3 dur3 vow4 dur4 vow5
2 3 3 3 1 3 4 3 5
s
f 0 .5
s
// cluster chord with O-A-IY-OO-E
//  st dur gain fund vibdel vibwth vibrte vowfn irise idecay
i 2 0  12  .1   7.05 4      .0125  5      4     1     3
// vow1 dur1 vow2 dur2 vow3 dur3 vow4 dur4 vow5
4 3 1 3 3 3 5 3 2
i 2 .01 . . 8.00 . . 4.9
i 2 .02 . . 8.02 . . 5.1
i 2 .03 . . 8.08 . . 4.8
i 2 .05 . . 7.10 . . 5.2
i 2 .08 . . 8.05 . . 4.7
i 2 .13 . . 8.07 . . 5.3
i 2 .21 . . 7.08 . . 4.6
i 2 .34 . . 6.04 . . 5.4

// female cluster with OO-O-A-E-IY
i 2 10    12 .07 9.05 2 .014 6   4 1 3 5 1 4 2 1 5 2 4 3
i 2 10.01 .  .   9.04 . .    5.7
i 2 10.02 .  .   9.02 . .    5.3
i 2 10.03 .  .   8.11 . .    6.1
i 2 10.05 .  .   8.07 . .    4.9
i 2 10.08 .  .   8.02 . .    5.2
i 2 10.13 .  .   7.08 . .    5.1
e
</CsScore>
</CsoundSynthesizer>
