<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-rice-bowl-modern.csd: Rice Bowl
// Glenn Ianaro. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab14@global:i = ftgen(14, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab17@global:i = ftgen(17, 0, 128, -23, "spiral-8x16x128x2x1over2")
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab13@global:i = ftgen(13, 0, 16384, -23, "cylinder-128x8")

// Scan synthesis with audio injection and dual scan paths
// Based on Paris Smaragdis Models

// include fm4.wav in ssdir

instr 2
  iamp:i = ampdb(p4)
  iamp = iamp * 0.5
  flt:i = p15
  res:i = p16

  a0:a = soundin("fm4.wav")
  a0 = a0 * 32768
  a1:a = a0 / 30000
  scanu 1, 0.01, 6, 2, 13, 14, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a1, 0, 0
  a1 = scans(iamp, cpspch(p5), 7, 0)
  a2:a = scans(iamp, cpspch(p5) * 1.01, 17, 0)
  cut:k = linseg:k(p17, p18 * p3, p19, p20 * p3, p21, p22 * p3, p23, p24 * p3, p25)
  af2:a = rezzy(a1 + a2, cut * flt, res)
  kamp:k = expseg:k(p6, p7 * p3, p8, p9 * p3, p10, p11 * p3, p12, p13 * p3, p14)
  outall (kamp * af2) / 3378
endin
</CsInstruments>
<CsScore>
// Initial condition

// Masses

// Centering force

// Damping

// Initial velocity

// Trajectories

// Spring matrices

// Note list

s

// a 0 0 42

//   str dur db pch  lv1 t1  lv2 t2  lv3 t3 lv4 t4  lv5   cut  res lv1 t1 lv2 t2 lv3 t3 lv4 t4  lv5

i 2 0 5 53 9.00 1 .1 .71 .2 .9 .4 .7 .3 .01 800 1 .1 1 1 0

i 2 7 5 57 9.00 1 .1 .71 .2 .8 .4 .7 .3 .001 1800 1 .1 1 1 0

i 2 14 5 57 9.00 1 .1 .71 .2 .9 .4 .9 .3 .01 400 1 .1 1 1 0

i 2 17 4 59 9.10 1 .1 .71 .2 .9 .4 .9 .3 .01 300 11 .1 1 1 0

i 2 22 5.4 59 9.001 1 .1 .71 .2 .9 .4 .9 .3 .001 800 11 .1 .5 1 .5 .1

i 2 28 5 53 9.00 1 .1 .71 .2 .9 .4 .7 .3 .001 800 1 .1 1 1 0

i 2 33.9 5 49 9.00 1 .1 .51 .2 .9 .4 .6 .3 .001 800 1 .1 1 1 0

i 2 40.3 6 41 8.1199 1 .1 .51 .2 .9 .4 .55 .3 .001 500 11 1 1 1 0

i 2 42 4 37 9.00 1 .1 .71 .2 .9 .4 .9 .3 .01 300 11 .1 1 1 0

i 2 46 6 31 8.1199 1 .1 .51 .2 .9 .4 .55 .3 .001 500 11 1 1 1 0

i 2 47 4 29 9.00 1 .1 .71 .2 .9 .4 .9 .3 .01 300 11 .1 1 1 0

s

a0 0 23

// a0 23 40

// tonal chord

s

i 2 0 5 65 9.001 .1 .1 .91 .2 .9 .4 .9 .3 .001 400 9 .1 1 1 0

i 2 0 5 51 9.091 1 .1 .7 .2 .9 .3 .9 .4 .001 1000 9 1 1 0 0

i 2 0.5 4 59 8.802 .1 .1 .91 .2 .9 .4 .9 .3 .001 200 16 .1 1 1 0

i 2 0.2 5 53 9.002 1 .1 .7 .2 .9 .3 .9 .4 .001 1300 25 1 1 .8 0

i 2 5 6 65 9.001 .1 .1 .91 .2 .9 .4 .9 .3 .001 400 9 .1 1 1 0

i 2 5 5 51 9.003 1 .1 .7 .2 .9 .3 .9 .4 .001 1000 9 1 1 0 0

i 2 4.5 5 64 8.8015 .1 .1 .91 .2 .9 .4 .9 .3 .001 200 16 .1 1 1 0

i 2 5.2 6 59 9.002 1 .1 .7 .2 .9 .3 .9 .4 .001 1300 25 1 1 .8 0

e
</CsScore>
</CsoundSynthesizer>
