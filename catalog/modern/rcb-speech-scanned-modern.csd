<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-scanned-modern.csd: A Voice Shakes a Scanned String
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab33@global:i = ftgen(33, 0, 16384, -23, "cylinder-128x8")
Tab44@global:i = ftgen(44, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab77@global:i = ftgen(77, 0, 128, -23, "spiral-8x16x128x2x1over2")

grvb@global:a init 0
instr 2
  amp:i = ampdb(p4)
  amp = amp * 0.5
  rvbsnd:i = 10
  ipan:i = p5
  a0:a = soundin("hamlet.aif")
  a0 = a0 * 32768
  a1:a = a0 / 30000
  // scanu init,irate,ifnvel,ifnmass,ifnstif,ifncentr,ifndamp,kmass,kstif,kcentr,kdamp,ileft,iright,kx,ky,ain,idisp,id

  scanu 1, 0.01, 6, 2, 33, 44, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a1, 1, 0
  // ar   scans kamp, kfreq,ifntraj,id[, korder]
  env:k = linen:k(amp, 1, p3, 1)
  a2:a = scans(env, cpspch(p5), 7, 0)
  a3:a = scans(env, cpspch(p5) * 1.01, 77, 0)
  aout:a = a3 + a2 + (a0 * 0.1)
  outs (aout * ipan) / 93623, (aout * (1 - ipan)) / 93623
  grvb = grvb + (aout * rvbsnd)
endin
</CsInstruments>
<CsScore>
// Initial condition

// Masses

// Spring matrices

// Centering force

// Damping

// Initial velocity

// Trajectories

// Note list

i 2 0 5 63 6.00 .1

i 2 4 7 60 7.00 .5

i 2 6 15 50 6.00 .1

i 2 10 5 60 8.00 .3

i 2 12 6 60 6.00 .4

i 2 15 7 60 5.50 .9

i 2 17 7 60 5.00 .7
</CsScore>
</CsoundSynthesizer>
