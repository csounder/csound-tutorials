<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-feedback-modern.csd: Electric Guitar Feedback
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1                      // very simple feedback simulator
  // does feedback work this way???
  // coded by Josep M Comajuncosas / sept.´98

  freq:k init 1152
  fdbk:k = linseg:k(0.9, p3 / 5, 1.4, p3 / 5, 0.9, p3 / 5, 1.2, 2 * p3 / 5, 1)
  sig:a = pluck(1, 123, 123, 0, 1)

  temp:a delayr 1 / 20

  acomb:a = deltapi(1 / freq)

  iir:a = dcblock(sig + fdbk * acomb)
  iir = iir - iir * iir * iir / 6

  delayw iir

  outall acomb * 0.61

endin

instr 2                      // repluck feedback simulator?
  // coded by Josep M Comajuncosas / sept.´98
  // This instrument is an accident ;-)
  // but it gives wonderful noises !

  env:k = linseg:k(0, 0.05, 0, p3 / 3, 1, p3 / 3, 1, p3 / 3, 0)
  freq:k = linseg:k(1152, p3 / 2, 673, p3 / 2, 451)
  acomb:a init 0
  fdbk:k = linseg:k(0.5, p3 / 5, 1.1, p3 / 5, 0.9, p3 / 5, 1.2, 2 * p3 / 5, 1)
  asig:a = repluck(0.4, 1, 123, 0.7, 0.1, acomb)

  temp:a delayr 1 / 20
  acomb = deltapi(1 / freq)  // acomb ROUTED BACK TO REPLUCK
  aiir:a = asig + fdbk * acomb

  // cheap clipper
  kiir:k = downsamp(aiir)
  kiir = (kiir > 1 ? 1 : kiir)
  kiir = (kiir < -1 ? -1 : kiir)
  aiir = upsamp(kiir)

  delayw aiir

  // cheap clipper (bis)
  ksig:k = downsamp(asig)
  ksig = (ksig > 1 ? 1 : ksig)
  ksig = (ksig < -1 ? -1 : ksig)
  asig = upsamp(ksig)

  outall asig * 0.61 * env

endin
</CsInstruments>
<CsScore>
// f1 0 8192 21 1

i 1 0 15
s
i 2 0 10
e
</CsScore>
</CsoundSynthesizer>
