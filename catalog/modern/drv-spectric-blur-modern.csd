<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-spectric-blur-modern.csd: SPECTRic
// Matthew Hines and Colman O'Reilly. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

turnon 1
instr 1999                               // the end
  event_i "e", 0, 45
endin

instr 1
  trig:k = metro(100)
  if (trig == 1) then
  gamp@global:k = chnget:k("amp")
  gcps@global:k = chnget:k("cps")
  gdepthL@global:k = chnget:k("depthL")
  gdepthR@global:k = chnget:k("depthR")
  gmix@global:k = chnget:k("mix")
  endif

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 2, 0, 60000
  endif
endin

instr 2
  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL
  amp:i = 1

  depthL:k = tonek(gdepthL, 10)
  depthR:k = tonek(gdepthR, 10)

  fftsize:i = 512
  overlap:i = fftsize * 0.25
  winsize:i = fftsize
  winshape:i = 0
  fftinL:f = pvsanal(inL, fftsize, overlap, winsize, winshape)
  fftinR:f = pvsanal(inR, fftsize, overlap, winsize, winshape)

  bin:k = oscili:k(gamp - 0.2, gcps, 1)

  fftblurL:f = pvsarp(fftinL, bin + 0.1, depthL, 1)
  fftblurR:f = pvsarp(fftinR, bin + 0.1, depthR, 1)

  outL:a = pvsynth(fftblurL)
  outR:a = pvsynth(fftblurR)

  outL = balance(outL, inL)
  outR = balance(outR, inR)

  mix:k = tonek(gmix, 10)
  outL = ntrpol:a(inL, outL, mix)
  outR = ntrpol:a(inR, outR, mix)

  outL = clip(outL, 0, 1)
  outR = clip(outR, 0, 1)

  outL = outL * amp
  outR = outR * amp

  outs outL, outR
endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
