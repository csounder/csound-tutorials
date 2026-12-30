<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-liu-oscillation-1-modern.csd: Feel My Oscillation, Part 1
// Yuan Liu. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .5, .3, .25, .2, .14, .125, .111)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 0, 0, 0, .25, 0, 0, 0, 0, .111)
Tab3@global:i = ftgen(3, 0, 8192, 10, 1)
Tab4@global:i = ftgen(4, 0, 8192, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab5@global:i = ftgen(5, 0, 8192, 10, 1, 0, 1)  // /3 0 1/5 0 1/7
Tab6@global:i = ftgen(6, 0, 8192, 10, 1, .06, .3, .05, 0, .1, .2, 0, .4, 1, 0, 1, .98)
Tab7@global:i = ftgen(7, 0, 8192, 10, 1, .593, .97, .638, .291, 1.4, 0, .1967, .389, 0, 1.222)

grvbsig@global:a init 0

instr 1                                            // my oscillation

  iamp:i = ampdb(p4)
  att:i = p6
  dec1:i = p7
  dec2:i = p8
  rel:i = p9
  sus:i = p3 - (att + dec1 + dec2 + rel)
  rvbgain:i = p10

  khz:k = expseg:k(p5 * 0.93, 0.4, p5, 0.2, p5 * 3, 0.1, p5 * 0.8, sus, p5 * 0.9, 2, p5 * 0.7)
  kamp:k = linseg:k(0, att, iamp, dec1, iamp * 0.9, dec2, iamp * 0.9, sus, iamp * 0.5, rel, 0)
  ami:k = line:k(iamp * 0.15, p3, iamp * 0)
  hzi:k = line:k(iamp * 0, p3, iamp * 0.4)
  anoise:a = rand:a(100)
  filt3:a = reson(anoise, 3000, 20)
  a3:a = oscil:a(hzi, 5, 3)
  a2:a = oscil:a(ami, 111, 1)
  a1:a = oscil:a(a2 + a3 + kamp, khz + filt3, 1)
  filt1:a = butterlp(a1, p11, p12)
  filt2:a = butterlp(filt1, p11, p12)
  kpan:k = oscil:k(0.5, p13, 5)
  sigl:a = a1 * (kpan + 0.5) * 0.5
  sigr:a = a1 * kpan * 0.5
  outs (filt2 + sigl * 0.9 * p14) / 39961, (filt2 + sigr * 0.9 * p15) / 39961
  grvbsig = grvbsig + filt2 * rvbgain
endin

instr 2                                            // can you feel

  amp:i = ampdb(p4)
  ihz:i = p5
  inoise:i = 10000
  att:i = p6
  dec1:i = p7
  ris:i = p8
  dec2:i = p9
  rel:i = p10
  sus:i = p3 - (att + dec1 + ris + dec2 + rel)
  rvbgain:i = p11
  bwidth:i = p12

  sig:a = randh:a(inoise, 2000, 2)
  filt1:a = butterlp(sig, ihz * 2, 1000)
  indx:k = expseg:k(0.01, att, 0.6, dec1, 0.4, ris, 0.55, dec2, 0.5, sus, 0.4, rel, 0.8)
  amod:k = oscil:k(indx, 0.08, 6)
  filt2:a = butterlp(filt1 * amod, ihz * 2, bwidth)
  panl:k = p13
  panr:k = p14
  outs (filt2 * panl) / 39961, (filt2 * panr) / 39961
  grvbsig = grvbsig + filt2 * rvbgain
endin

instr 3

  amp:i = p4
  ihz:i = p5
  inoise:i = p6
  att:i = p7
  dec:i = p8
  rel:i = p9
  sus:i = p3 - (att + dec + rel)
  bwidth:i = p10
  rvbgain:i = p11

  env1:k = expseg:k(0.01, att, p4, dec, p4 * 0.7, sus, p4 * 0.5, rel, 0.01)
  env2:k = linseg:k(0.05, p3 * 0.3, 3, p3 * 0.7, 22)
  env3:k = line:k(15000, p3, 32)
  sig1:a = rand:a(inoise * env2 * 0.5)
  mod:k = oscil:k(env3, env2, 1)                   // square
  bwm1:k = oscil:k(env3 * 0.2, env2, 3)
  filt1:a = butterbp(sig1, mod, bwm1 * 0.3)
  balsig:a = oscil:a(p4, 0, 3)
  bal:a = balance(filt1, balsig)
  panr:k = line:k(1, p3, 0)
  panl:k = (1 - panr)
  outs (filt1 * panl * 0.3) / 39961, (filt1 * panr * 0.3) / 39961
  grvbsig = grvbsig + bal * rvbgain
endin

instr 4

  rvbgain:i = p7
  panl:i = p8
  panr:i = 1 - panl
  freq:i = cpspch(p5)
  k2:k = linseg:k(p5, p3, p6)
  k1:k = expseg:k(0.1, p3 / 4, p4, p3 / 4, 10000, p3 / 4, p4, p3 / 4, 0.1)
  a1:a = oscil:a(k1, k2 + freq, 7)
  outs (a1 * 0.2 * panl) / 39961, (a1 * 0.2 * panr) / 39961
  grvbsig = grvbsig + a1 * rvbgain
endin

instr 5

  amp:i = ampdb(p4)
  iscale:i = amp * 0.17
  freq:i = cpspch(p5)
  k1:k = linen:k(iscale, p6, p3, p7)
  a10:a = oscil:a(k1, freq * 0.519, 7)
  a9:a = oscil:a(k1, freq * 0.911, 7)
  a8:a = oscil:a(k1, freq * 0.79, 7)
  a7:a = oscil:a(k1, freq * 0.857, 7)
  a6:a = oscil:a(k1, freq * 1.38, 7)
  a5:a = oscil:a(k1, freq * 1.2, 7)
  a4:a = oscil:a(k1, freq * 0.893, 7)
  a3:a = oscil:a(k1, freq * 0.996, 7)
  a2:a = oscil:a(k1, freq * 1.0599, 7)
  a1:a = oscil:a(k1, freq * 0.85, 7)
  a1 = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10
  panr:k = oscil:k(0.7, 0.3, 3)
  panl:k = 1 - panr
  outs (a1 * panl) / 39961, (a1 * panr * 1.8) / 39961
endin

instr 6                                            // attension

  rvbgain:i = p6
  ipanr:i = p7
  ipanl:i = p8
  amp1:k = linen:k(p4, p3 * 0.01, p3, p3 * 0.99)
  dx1:k = linseg:k(4, p3 * 0.02, 0, p3 * 0.02, 4, p3 * 0.96, 0)
  mod1:k = linseg:k(4, p3 * 0.02, 0, p3 * 0.02, 12, p3 * 0.99, 0)
  sig1:a = foscil(amp1, p5, 1, mod1, dx1, 4)
  amp2:k = linen:k(p4, p3 * 0.01, p3, p3 * 0.99)
  dx2:k = linseg:k(4, p3 * 0.02, 1, p3 * 0.02, 4, p3 * 0.96, 0)
  mod2:k = linseg:k(3, p3 * 0.02, 0, p3 * 0.02, 9, p3 * 0.99, 0)
  sig2:a = foscil(amp2, p5 * 0.5, 1, mod2, dx2, 4)
  mix:a = sig1 * sig2
  bal:a = balance(mix, sig1)
  kpanr:k = line:k(p7, p3, p8)
  kpanl:k = (1 - kpanr)
  outs (bal * kpanl) / 39961, (bal * kpanr) / 39961
  grvbsig = grvbsig + bal * rvbgain
endin

instr 10                                           // don't **** with me

  iamp:i = ampdb(p4)
  att:i = p5
  dec:i = p6
  rel:i = p7
  sus:i = p3 - (att + dec + rel)
  bwidth:i = p8
  rvbgain:i = p9

  kamp:k = expseg:k(0.01, att, iamp * 0.9, dec, iamp, sus, iamp * 0.7, rel, 0.01)
  rmhz:k = line:k(4105.6, p3, 513.2)
  rmd1:a = oscil:a(kamp * 1.5, rmhz, 1)
  rmd2:a = oscil:a(iamp, 111.1, 1)
  nohz:k = line:k(2, p3, 5000)
  hzm1:k = randi:k(iamp, nohz)
  sig:a = oscili:a(rmd1 * rmd2, hzm1, 4)
  hzm2:k = linseg:k(2, p3 * 0.5, 20000, p3 * 0.025, 20000, p3 * 0.05, 4000, p3 * 0.008, 85, p3 * 0.2, 18000, p3 * 0.001, 55, p3 * 0.15, 45, p3 * 0.1, 20)
  filt:a = butterbp(sig * 10, hzm2 * 0.5, bwidth)  // filter1
  bal1:a = balance(filt, rmd1)
  bal2:a = balance(bal1, rmd1 * 0.1)
  panr:k = oscil:k(1, 0.045, 3)
  panl:k = (1 - panr)
  outs (bal2 * (panl + 0.5)) / 39961, (bal2 * (panr + 0.5) * 1.3) / 39961
  grvbsig = grvbsig + bal2 * rvbgain
endin

instr 100

  rvbtime:i = p4
  sig:a = reverb(grvbsig, rvbtime)
  outs sig / 39961, sig / 39961
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
// 1  2  3  4  5  6  7  8  9  10  11  12  13  14  15

i 1 0 30 78 80 .005 .05 2 5 .05 3600 1300 5 1 1

i 1 3 15 77 80 .005 .05 2 2 .02 2800 1500 6 0 1

i 1 6.5 15 74 80 .005 .05 2 2 .02 3000 1700 3 1 0

i 1 10 20 71 80 .005 .05 2 2 .02 3200 1300 8.1 1 1

i 2 10 75 73 500 1 .03 .05 .2 2 .2 1000 1 1

i 2 31.015 15 20 250 1 .03 .05 .2 2 .2 500 1 0

i 2 31.033 15 22 1000 1 .03 .05 .2 2 .2 200 0 1

i 2 47.071 15 53 250 1 .03 .05 .2 2 .2 500 1 0

i 2 47.063 15 53 1000 1 .03 .05 .2 2 .2 200 0 1

i 2 50.071 25 60 250 1 .03 .05 .2 2 .2 500 0 1

i 2 50.063 25 60 1500 1 .03 .05 .2 2 .2 200 1 0

i 3 22.7 7 6000 500 12200 .01 4 1 150 .03

i 4 47 1 300 10 8 .007 1

i 4 51 .5 100 9.03 8 .007 .7

i 4 52 .4 300 11.05 8 .003 .9

i 4 53 .7 220 9.11 8 .007 .3

i 4 53.7 .7 300 10.055 8 .004 .4

i 4 53.98 .2 350 10.041 8 .007 .8

i 4 54 .8 380 8.11 8 .01 0

i 4 54.1 .06 100 11.03 8 .007 .7

i 4 54.2 .1 300 10.01 8 .007 .4

i 4 54.33 .05 220 9.08 8 .005 .9

i 4 54.4 .3 200 10.05 8 .007 0

i 4 54.7 .1 150 11.105 8 .008 1

i 4 54.77 .2 300 11.097 8 .007 0

i 4 54.79 .2 350 9.042 8 .008 1

i 4 54.8 .08 380 11.11 8 .007 0

i 4 56.15 .06 100 12.03 8 .007 .7

i 4 56.02 .1 300 10.01 8 .007 .4

i 4 56.33 .05 220 9.08 8 .005 .9

i 4 56.4 .3 200 10.05 8 .007 0

i 4 59.7 .1 150 11.105 8 .008 1

i 4 59.77 .2 300 12.097 8 .007 0

i 4 59.79 .2 350 11.042 8 .008 1

i 4 59.8 .08 380 12.11 8 .007 0

i 4 62.21 .06 100 11.03 8 .005 .7

i 4 62.2 .1 300 10.01 8 .007 .4

i 4 62.33 .05 220 9.08 8 .005 .9

i 4 63.4 .3 200 10.05 8 .007 0

i 4 63.7 .1 450 11.105 8 .008 1

i 4 63.77 .2 300 11.097 8 .007 0

i 4 64.79 .2 350 9.042 8 .008 1

i 4 64.8 .08 380 11.11 8 .007 0

i 4 68.21 .06 100 11.03 8 .007 .7

i 4 68.3 .1 300 10.01 8 .007 .4

i 4 68.33 .05 220 9.08 8 .005 .9

i 4 69.4 .3 200 10.05 8 .007 0

i 4 69.7 .1 250 11.105 8 .008 1

i 4 70.77 .2 300 11.097 8 .007 0

i 4 70.79 .2 350 9.042 8 .008 1

i 4 74.8 .08 380 11.11 8 .007 0

i 4 74.82 .06 100 11.03 8 .007 .7

i 4 74.85 .1 300 10.01 8 .007 .4

i 4 74.87 .05 220 9.08 8 .005 .9

i 4 74.89 .3 200 10.05 8 .007 0

i 4 76 .4 450 11.105 8 .008 1

i 4 78.3 .2 300 11.097 8 .007 0

i 4 79.79 .2 350 9.042 8 .008 1

i 4 81.8 .08 380 11.11 8 .003 .4

i 4 81.83 .2 300 11.097 8 .007 0

i 4 81.9 .2 350 9.042 8 .008 1

i 4 81.91 .08 380 11.11 8 .007 0

i 4 83.8 .08 380 11.11 8 .007 .4

i 4 83.83 .2 300 11.097 8 .007 0

i 4 83.9 .2 350 9.042 8 .008 1

i 4 83.91 .08 380 11.11 8 .007 0

i 4 84.8 .08 380 11.11 8 .007 .4

i 4 85.83 .2 300 11.097 8 .007 0

i 4 85.9 .2 350 9.042 8 .008 1

i 4 85.91 .08 380 11.11 8 .007 0

i 4 85.95 .08 380 11.11 8 .007 0

i 4 70 8 200 10 8 .01 .7

i 4 84.5 1 500 11.8 8 .01 .1

i 5 47 1 70 5.2 .001 .3

i 5 49 1 68 5.19 .02 .2

i 5 50 1 66 5.21 .01 .2

i 5 53.2 1 63 5.4 .1 .1

i 5 71 16 80 5.2 .001 3

i 5 72 14 78 5.19 2 2

i 5 74 12 76 5.21 .01 2

i 5 77.2 10 73 5.4 1 2

i 6 5 5 5000 125 0 1 0

i 6 7 5 3600 100 .003 0 1

i 6 31 10 1000 500 .05 0 1

i 6 46.5 1 700 50 .1 1 0

i 6 85 3 4000 50 .02 1 0

i 10 86 40 90 0.01 1.5 5 200 .06

i 100 0 100 5
</CsScore>
</CsoundSynthesizer>
