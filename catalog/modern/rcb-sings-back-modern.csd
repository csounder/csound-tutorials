<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-sings-back-modern.csd: The Computer Sings Back
// Guto Caminhoto. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .002, .2, .06, .025, .002)

// Guto Caminhoto
// http://members.tripod.com/Guto001/index.html
// Guto 03/2000

instr 1                                                   // pitch tracker
  setksmps 1
  inl:a, inr:a soundin "hamlet-stereo.aif", 0             // file input
  inl = inl * 32768
  inr = inr * 32768
  // ainl, ainr ins
  ain:a = dcblock(inl)                                    // adjust DC

  octs:i = 8
  prd:i = 0.002
  frqs:i = 24
  iq:i = 32
  hann:i = 0
  dbout:i = 3
  dsprd:i = 0
  dsines:i = 0

  wsig:w spectrum ain, prd, octs, frqs, iq, hann, dbout, dsprd, dsines
  krms:k = rms(ain, 20)                                   // find a monaural rms value
  var:k = 0.6 + krms / 8000                               // & use to gate the pitch variance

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
  cps:k = cpsoct(oct) * p4                                // transpose
  car:k = 1
  mod:k = 1
  amp1:k = amp * p5                                       // scale amplitude
  amp2:k = port(amp1, 0.001)                              // declick
  ndx:k = amp * p6                                        // changes kndx with amplitude
  ifn:i = 1
  iphs:i = 0
  fm1:a = foscili(amp2 * 1.1, cps, car * 1.01, mod, ndx * 1.01, ifn, iphs) // fm
  fm2:a = foscili(amp2, cps * 1.1, car, mod * 1.1, ndx, ifn, iphs) // fm
  ind:a = delay(ain, 0.245)                               // adjust to pitch tracker delay
  env:a = linen:a(1, 0.01, p3, 0.246)
  outl:a = fm1 * env
  outr:a = fm2 * env
  outdry:a = ind
  outs (outl + (ind * 0.2)) / 11703, (outr + (ind * 0.2)) / 11703
endin
</CsInstruments>
<CsScore>
//  p4-transp  p5-ampscale p6-indxmod

i 1 0 6 8 50 .01
s
i 1 0 6 16 50 .01
s
i 1 0 6 4 100 .5
s
i 1 0 6 .5 50 .3
s
i 1 0 6 2 50 .8
</CsScore>
</CsoundSynthesizer>
