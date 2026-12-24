<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-spectrum-track-modern.csd: A Tracker from the Year 2000
// Guto Caminhoto. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .002, .2, .06, .025, .002)

// Guto Caminhoto

// http://members.tripod.com/Guto001/index.html
// Guto 03/2000

instr 1                          // pitch tracker
  setksmps 1
  ain:a = soundin("fox.wav", 0)  // file input
  ain = ain * 32768
  ain = dcblock(ain)             // adjust DC
  octs:i = 8
  prd:i = 0.002
  frqs:i = 24
  iq:i = 32
  hann:i = 0
  dbout:i = 3
  dsprd:i = 0
  dsines:i = 0
  wsig:w spectrum ain, prd, octs, frqs, iq, hann, dbout, dsprd, dsines
  krms:k = rms(ain, 20)          // find a monaural rms value
  var:k = 0.6 + krms / 8000      // & use to gate the pitch variance
  ilo:i = 7.0
  ihi:i = 10.0
  strt:i = 8.0
  dbthres:i = 10
  nptls:i = 4
  rolof:i = 0.75
  odd:i = 1
  conf:i = 12
  ntrp:i = 1
  fprd:i = 0
  wtflg:i = 0
  oct:k, amp:k specptrk wsig, var, ilo, ihi, strt, dbthres, nptls, rolof, odd, conf, ntrp, fprd, wtflg
  // use extracted pitch and amplitude to control foscili
  cps:k = cpsoct(oct) * 0.75     // transpose
  car:k = 1
  mod:k = 1
  amp1:k = amp * 120             // scale amplitude
  amp2:k = port(amp1, 0.001)     // declick
  ndx:k = amp * 0.12             // changes kndx with amplitude
  ifn:i = 1
  iphs:i = 0
  fm1:a = foscili(amp2, cps, car, mod, ndx, ifn, iphs) // fm
  ind:a = delay(ain, 0.245)      // adjust to pitch tracker delay
  env:a = linen:a(1, 0.01, p3, 0.246)
  out1:a = fm1 * env
  out2:a = ind * 0.1
  outs out1 / 8192, out2 / 8192
endin
</CsInstruments>
<CsScore>
// p1 p2 p3
// i# ini dur
i 1 0 30
</CsScore>
</CsoundSynthesizer>
