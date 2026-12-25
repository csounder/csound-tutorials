<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-spectral-freeze-steps-modern.csd: Spectral Freeze
// Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 10
  trig:k = metro(100)
  if (trig == 1) then

  gfreezea@global:k = int(phasor:k(0.37) * 2)  // 0 lets the sound pass, 1 holds it
  gfreezef@global:k = int(phasor:k(0.29) * 2)  // 0 lets the sound pass, 1 holds it
  endif

endin

instr 1
  ampfix:i = 0.9
  inL:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  inR:a = inL

  fftsize:k init 1024

  overlap:k = fftsize / 8

  keepform:i = 0
  igain:i = 1

  kSwitch:k = changed(fftsize, gfreezef, gfreezea)
  if kSwitch=1 then
  reinit START
  endif

START:
  winsize:i = i(fftsize)
  fsigL1:f = pvsanal(inL, i(fftsize), i(overlap), winsize, 1)
  fsigR1:f = pvsanal(inR, i(fftsize), i(overlap), winsize, 1)
  fsigL2:f = pvsfreeze(fsigL1, gfreezea, gfreezef)
  fsigR2:f = pvsfreeze(fsigR1, gfreezea, gfreezef)
  outL:a = pvsynth(fsigL2)
  outR:a = pvsynth(fsigR2)
  rireturn

  outch 1, outL * ampfix, 2, outR * ampfix
endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
