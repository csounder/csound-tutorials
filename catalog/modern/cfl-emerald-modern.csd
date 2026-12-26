<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-emerald-modern.csd: Emerald
// Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)
Tab5@global:i = ftgen(5, 0, 2048, 10, 5, 3, 2, 1, 0)
Tab6@global:i = ftgen(6, 0, 2048, 10, 8, 10, 7, 4, 3, 1)
Tab7@global:i = ftgen(7, 0, 2048, 10, 7, 9, 11, 4, 2, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 2048, 10, 0, 0, 0, 0, 7, 0, 0, 0, 0, 2, 0, 0, 0, 1, 1)
Tab9@global:i = ftgen(9, 0, 2048, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
Tab10@global:i = ftgen(10, 0, 2048, 10, 10, 0, 9, 0, 8, 0, 7, 0, 6, 0, 5)
Tab11@global:i = ftgen(11, 0, 2048, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1)
Tab12@global:i = ftgen(12, 0, 2048, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3)
Tab13@global:i = ftgen(13, 0, 2048, 10, 10, 0, 0, 0, 0, 3, 1)
Tab14@global:i = ftgen(14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180)
Tab15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)
Tab16@global:i = ftgen(16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)
Tab17@global:i = ftgen(17, 0, 9, 5, .1, 8, 1)
Tab18@global:i = ftgen(18, 0, 17, 5, .1, 10, 1, 6, .4)
Tab19@global:i = ftgen(19, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab20@global:i = ftgen(20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0)
Tab21@global:i = ftgen(21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0)
Tab22@global:i = ftgen(22, 0, 9, -2, .001, .004, .007, .003, .002, .005, .009, .006)

// ;  Emerald
// ; A real-time adaptation of "Green"
// ;  by Richard Boulanger
// ;  from "Trapped in Convert - 1979"
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gcenttmp@global:k init 0  // Cents, -100 to 100
gsemi@global:k init 0     // Semitones, -12 to 12
gvoices@global:k init 12  // Number of voices, 1 to 24
gp11@global:k init 5      // Modulator: Modulation index, 1 to 20
gkp9@global:k init 0.24   // Carrier glide, 0 to 2
gkp3@global:k init 2.7    // Modulator: Modulation attack, 0.5 to 10
gp10@global:k init 3.5    // Modulator: Modulation sustain, 1 to 20
gkp8@global:k init 0.5    // Pan direction, 0 to 1
grev@global:k init 0.23   // Reverb: Time, 0 to 1
gpan@global:k init 2.02   // Reverb: Pan rate, 0 to 5
gatt@global:k init 0.37   // Envelope: Attack, 0.001 to 10
gdec@global:k init 1      // Envelope: Decay, 0 to 1
gsus@global:k init 0.74   // Envelope: Sustain, 0 to 1
grel@global:k init 1      // Envelope: Release, 0 to 10
gspread@global:k init 0.5 // Spread, -1 to 1
gdetune@global:k init -0.02 // Detune, -0.5 to 0.5

// Native migration: original GUI defaults; host reapplies current state before prime.
seed 0

grvb@global:a init 0
turnon 2

// ctrlinit  1, 7,100, 3,64, 13,64, 14,90, 15,64, 16,30

// ; Voice "Stealing" Instrument
instr 1999                // the end
  event_i "e", 0, 12
endin

instr 2
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

instr 3

  // p6 = amp
  // p7 = reverb send factor
  // p8 = pan direction
  // ... (1.0 = L -> R, 0.1 = R -> L)
  // p9 = carrier freq
  // p10 = modulator freq
  // p11 = modulation index
  // p12 = rand freq

  // ip3            = 1 ;midic7    16, 1,10

  // Tuning Block:
  gbend@global:k init 0   // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127
  amp = amp * 0.15

  ip6:i = 1               // midic7 7, 0, 2000
  // kp7            midic7    9, 0, 1
  ip8:i = 1               // midic7 10, .1, 1
  ip9:i = 4               // midic7 11, 1, 10
  ip9 = int(ip9)
  // ip10      = 2;     midic7    12, 1, 10
  // ip10           =         int(ip10)
  // kp11      = 1;     midic7    13, 1, 10
  ip12:i = 1              // midic7 14, 1, 10

  // k1             line      ip9, i(gkp3), 1
  k1:k = linsegr:k(i(gkp9), i(gkp3), 1, 1, 1, 0, 0.001)

  k2:k = madsr:k(i(gkp3), 0.1, i(gp10), 1)
  // k2             line      1, i(gkp3), i(gkp10)

  k4:k = expsegr:k(2, i(gkp3), ip12, i(gkp3), 2, 0, 0.001)
  k5:k = linsegr:k(0, i(gkp3) * 0.8, 8, i(gkp3) * 0.2, 8, 0, 0.001)
  k7:k = randh:k(gp11, k4)
  k6:k = oscil:k(k4, k5, 1, 0.3)

  env1:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  // xamp, xcps,       xcar, xmod, kndx, ifn [,iphs]
  a1:a = foscil(env1, frq1 + k6, k1, k2, k7, 1)
  a2:a = foscil(env1, frq2 + k6, k1, k2, k7, 1)

  kpan:k = linsegr:k(int(i(gkp8)), i(gkp3) * 0.7, frac(i(gkp8)), p3 * 0.3, int(i(gkp8)), 0, 0.001)

  mgate:k = 1             // Linsegr 0 1 1 1 0

  out1:a = a1 * kpan * mgate
  out2:a = a2 * (1 - kpan) * mgate

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out2 * (1 - gspread)) + (out2 * gspread)) * 0.5

  outs outL * amp, outR * amp
  grvb = grvb + (a1 * 0.5)
endin

instr 99                  // p4 = panrate
  amp:i = 0.5
  k1:k = oscil:k(0.5, gpan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 2.1)
  sig = dcblock2(sig)
  outs sig * k2 * grev * amp, sig * k3 * (-1) * grev * amp
  clear grvb
endin

// Host Off/queue recovery: clear held notes and reset the original reverb.
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds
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

i 99 0 9.5 32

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
