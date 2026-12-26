<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-pearl-modern.csd: Pearl
// Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Pearl
// ; A real-time adaptation of "Ivory"
// ;  by Richard Boulanger
// ;  from "Trapped in Convert - 1979"
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.75                              // Envelope: Attack, 0.001 to 6
gdec@global:k init 1                                 // Envelope: Decay, 0 to 1
gsus@global:k init 1                                 // Envelope: Sustain, 0 to 1
grel@global:k init 1                                 // Envelope: Release, 0.001 to 6
gcenttmp@global:k init 0                             // Cents, -100 to 100
gsemi@global:k init 0                                // Semitones, -12 to 12
gvoices@global:k init 12                             // Number of voices, 1 to 24
gspread@global:k init 0.5                            // Spread, 0 to 1
gdetune@global:k init 0                              // Detune, -0.5 to 0.5
gkp8@global:k init 1.5                               // Glide onset time, 1 to 20
gkp9@global:k init 1                                 // Glide ratio, 0.5 to 2
gvibfrq@global:k init 10                             // Vibrato: Frequency, 1 to 22
gvibdep@global:k init 1                              // Vibrato: Depth, 0 to 5
gdur@global:k init 0                                 // Duration

// Original Pearl GUI defaults, applied again by host before prime.

seed 0
turnon 2

gif1@global:i = ftgen(1, 0, 8192, 10, 1)
gif2@global:i = ftgen(9, 0, 2048, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
gif3@global:i = ftgen(11, 0, 2048, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1)
gif4@global:i = ftgen(12, 0, 2048, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3)

// ; Voice "Stealing" Instrument
instr 1999                                           // the end
  event_i "e", 0, 9
endin

instr 2
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

instr 3
  // Tuning Block:
  gbend@global:k init 0                              // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127

  amp = amp * 0.5

  frq:k = frq1 + (frq1 * 0.0001)

  // iamp           midic7    7, 0, 2000          ; CONTROLLER 7 = AMP

  gdur = 10

  glis:k = expseg:k(1, i(gkp8), 1, i(gkp8) * 2, i(gkp9), 1600, i(gkp9))

  k1:k = 1                                           // linenr 5, i(gkdur), 1, 0; 0, i(kdur), 5
  k2:k = oscil:k(k1 * gvibdep, gvibfrq, 1)
  k3:k = linsegr:k(0, 0.7, amp, 0.3, amp, 0, 0.001)  // 0, i(kdur) * .7, iamp, i(kdur) * .3, 0
  a1:a = oscil:a(k3, (frq + k2) * glis, 1)

  k4:k = linsegr:k(0, 0.6, 6, 0.4, 0.001)            // linseg 0, i(kdur) * .6, 6, i(kdur) * .4, 0
  k5:k = oscil:k(k4 * gvibdep, gvibfrq * 0.9, 1, 1.4)
  k6:k = linsegr:k(0, 0.9, amp, 0.1, amp, 0, 0.001)  // linseg 0, i(kdur) * .9, iamp, i(kdur) * .1, 0
  a3:a = oscil:a(k6, ((frq + 0.009) + k5) * glis, 9, 0.2)

  k10:k = expsegr:k(1, 0.99, 3.1, 0.1, 3.1, 0, 0.001) // expseg 1, i(kdur) * .99, 3.1, i(kdur) * .01, 3.1
  k11:k = oscil:k(k10 * gvibdep, gvibfrq * 0.97, 1, 0.6)
  k12:k = expsegr:k(0.001, 0.8, amp, 0.002, amp, 0, 0.001) // expseg .001, i(kdur) * .8, iamp, i(kdur) * .2, .001
  a7:a = oscil:a(k12, ((frq2 + 0.005) + k11) * glis, 11, 0.5)

  k13:k = expsegr:k(1, 0.4, 3, 1, 3, 0, 0.001)       // expseg 1, i(kdur) * .4, 3, i(kdur) * .6, .02
  k14:k = oscil:k(k13 * gvibdep, gvibfrq * 0.99, 1, 0.4)
  k15:k = 1                                          // expseg .001, i(kdur) *.5, iamp, i(kdur) *.1, iamp *.6, i(kdur) *.2, iamp *.97, i(kdur) *.2, .001
  a9:a = oscil:a(k15, ((frq2 + 0.003) + k14) * glis, 12, 0.8)

  mgate:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))

  out1:a = (a1 + a3) * mgate
  out2:a = (a7 + a9) * mgate
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  outs outL * 2.7, outR * 2.7
endin

// Host Off/overflow recovery: Pearl has no reverb instrument.
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds
// TRAPPED IN CONVERT
// Richard Boulanger
// i1: p6=amp,p7=vibrat,p8=glisdeltime (default < 1),p9=frqdrop
// i2: p6=amp,p7=rvbsnd,p8=lfofrq,p9=num of harmonics,p10=sweeprate
// i3: p6=amp,p7=rvbsnd,p8=rndfrq
// i4: p6=amp,p7=fltrswp:strtval,p8=fltrswp:endval,p9=bdwth,p10=rvbsnd
// i5: p6=amp,p7=rvbatn,p8=pan:1.0,p9=carfrq,p10=modfrq,p11=modndx,p12=rndfrq
// i6: p5=swpfrq:strt,p6=swpfrq:end,p7=bndwth,p8=rvbsnd,p9=amp
// i7: p4=amp,p5=frq,p6=strtphse,p7=endphse,p8=ctrlamp(.1-1),p9=ctrlfnc
// p10=audfnc(f2,f3,f14,p11=rvbsnd
// i8: p4=amp,p5=swpstrt,p6=swpend,p7=bndwt,p8=rnd1:cps,p9=rnd2:cps,p10=rvbsnd
// i9: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i10: p4=0,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i11: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd
// i12: p6=amp,p7=swpstrt,p8=swppeak,p9=bndwth,p10=rvbsnd
// i13: p6=amp,p7=vibrat,p8=dropfrq
// i98: p2=strt,p3=dur
// i99: p4=pancps
// FUNCTIONS

// i1 0   600000
// i22 0   600000

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
