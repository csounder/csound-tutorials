<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-copper-modern.csd: Copper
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

// ;  Copper
// ; by Richard Boulanger
// ;  from "Trapped in Convert - 1979"
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gcenttmp@global:k init 0  // Cents
gsemi@global:k init 0     // Semitones
gvoices@global:k init 12  // Number of voices, 1 to 24
gkp4@global:k init 5      // Phasor speed, 0 to 20
gkp3@global:k init 20     // Sweep start, 20 to 500
gkp6@global:k init 5000   // Sweep end, 500 to 8000
gkp7@global:k init 0.1    // Bandwidth, 0.01 to 1
gkp8@global:k init 0.5    // Reverb: Time, 0 to 3
gpan@global:k init 3      // Reverb: Pan rate, 0 to 5
gatt@global:k init 1.2    // Envelope: Attack, 0.02 to 6
gdec@global:k init 1      // Envelope: Decay, 0 to 1
gsus@global:k init 1      // Envelope: Sustain, 0 to 1
grel@global:k init 1.5    // Envelope: Release, 1.5 to 6

grvb@global:a init 0

// ; Voice "Stealing" Instrument
instr 2
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

instr 3

  // p5 = filtersweep startfreq
  // p6 = filtersweep endfreq
  // p7 = bandwidth
  // p8 = reverb send factor
  // p9 = amp

  frq:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  funcl:i = 1

  k1:k = phasor:k(gkp4, 0)
  k2:k = table3:k(k1 * funcl, 19, 0, 0, 1)

  anoise:a = rand:a(0.1)
  k3:k = expsegr:k(frq * 8 + 0.001, i(gkp3) + 0.001, i(gkp6) + 0.001, 1, i(gkp6) + 0.001, 0.001, 0.001)
  a1:a = butterbp(anoise, k3 * k2, (k3 * gkp7) + 0.0001, 1)

  mgate:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  env:k = madsr:k(0.1, 1, 1, i(grel))
  sig:a = a1 * mgate * amp * env
  sig = sig * 6
  sig = clip(sig, 0, 0.99)
  outs sig * 7.2, sig * 7.2
  grvb = grvb + (sig * gkp8)
endin

instr 99
  k1:k = oscil:k(0.5, gpan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 2.1)
  sig = dcblock2(sig)
  outs (sig * k2 * 0.25) * 7.2, ((sig * k3) * (-1) * 0.25) * 7.2
  clear grvb
endin
</CsInstruments>
<CsScore>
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

i 2  0 9.5
i 99 0 9.5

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
