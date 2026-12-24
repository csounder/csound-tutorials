<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-pdetect-modern.csd: Pitch Tracker
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 4096, 1, 4096, 0)

zakinit 30, 30

// sound source

// simple sin wave generator
instr 1

  iamp:i = p4
  fqc:i = p5
  zout:i = p6
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)

  sin1:a = oscil:a(kamp, fqc, 1)
  zawm sin1, zout

endin

// pluck physical model
instr 2

  iamp:i = p4                                // amplitude
  fqc:i = p5                                 // convert to frequency
  tab1:i = p6                                // initial table
  meth:i = p7                                // decay method
  ioutch:i = p8                              // output channel

  kamp:k = linseg:k(0, 0.002, iamp, p3 - 0.004, iamp, 0.002, 0) // declick

  plk:a = pluck(kamp, fqc, fqc, tab1, meth)  // pluck waveguide model
  zawm plk, ioutch                           // write to output
  gifqc@global:i = fqc
endin

instr 10

  mnfqc:i = p4
  mxtim:i = 1 / p4
  mxfqc:i = p5
  mntim:i = 1 / p5
  zin:i = p6
  zout:i = p7
  lkmax:k init 3
  lkmin:k init 0.8
  looklow:k init 1
  lookhi:k init 0
  kt2:k init mntim
  kt1:k init mxtim
  gkfqc@global:k init 1 / mxtim
  osc1:k init 0

  sig:a = zar(zin)

  osc2:k = osc1
  osc1 = oscil:k(1, mnfqc, 4)

  dtime:k = osc1 * mxtim + mntim

  del1:a delayr mxtim + mntim
  del2:a = deltapi(dtime)
  delayw sig

  del3:a = del1 - del2
  rms1:k = rms(del3, 1 / mntim / 16)
  rms2:k = rms(del3, 1 / mxtim / 16)
  find:k = rms1 / (rms2 + 1)

  if (looklow != 1) goto cont1
  if (find >= lkmin) goto cont1
  kt2 = kt1
  kt1 = dtime
  if (osc2 < osc1) goto cont3
  gkfqc = 0.5 / (kt2 > kt1 ? kt2 - kt1 : kt1 - kt2)
cont3:
  looklow = 0
  lookhi = 1
  goto cont2

cont1:
  if (lookhi != 1) goto cont2
  if (find <= lkmax) goto cont2
  looklow = 1
  lookhi = 0

cont2:

  aout:a = find * 10000
  // aout     =         krms1
  // aout     =         100*gkfqc
  // aout     =         10/kt1

  zaw aout, zout

endin

instr 20

  zout:i = p4

  // kamp linseg 0,   .002, p4, p3-.004, p4, .002, 0

  sin1:a = oscil:a(20000, gkfqc, 1)
  zaw sin1, zout

endin

// mixer section
// sta dur  CH1  gain  pan  CH2  gain  pan  CH3  gain  pan  CH4  gain  pan

// mixer
instr 100
  sig1:a = zar(p4)
  gl1:i = p5 * p6
  gr1:i = p5 * (1 - p6)
  sig2:a = zar(p7)
  gl2:i = p8 * p9
  gr2:i = p8 * (1 - p9)
  sig3:a = zar(p10)
  gl3:i = p11 * p12
  gr3:i = p11 * (1 - p12)
  sig4:a = zar(p13)
  gl4:i = p14 * p15
  gr4:i = p14 * (1 - p15)

  sigl:a = sig1 * gl1 + sig2 * gl2 + sig3 * gl3 + sig4 * gl4
  sigr:a = sig1 * gr1 + sig2 * gr2 + sig3 * gr3 + sig4 * gr4

  outs sigl / 65536, sigr / 65536
  zacl 0, 30

endin
</CsInstruments>
<CsScore>
// WAVEFORMS
// SINE WAVE

// TRIANGLE WAVE -1 TO 1

// TRIANGLE WAVE 0 TO 1

// PLUCK
// i2  0.0  1.0  16000  220   0     1    1
i 1 0 1 20000 220 1

// PITCH DETECTOR
//   STA DUR MINFQC MAXFQC INCH OUTCH
i 10 0   1   50     2000   1    2

// SINE
//   STA DUR OUTCH
i 20 0   1   3

// MIXER
//    STA DUR CH1 GAIN PAN CH2 GAIN PAN CH3 GAIN PAN CH4 GAIN PAN
i 100 0   1.1 1   1    1   2   1    0   3   0    1   3   0    0
</CsScore>
</CsoundSynthesizer>
