<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-shift-and-scale-modern.csd: Shift, Then Transpose
// Iain McCurdy and Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 10
  trig:k = metro(100)
  if (trig == 1) then
  gshift@global:k init 150               // Shift in Hz, -500 to 2000
  glofreq@global:k init 0                // Lowest frequency, 0 to 2000
  gform@global:k init 0
  gscale@global:k init 1                 // Transpose, 0.5 to 2
  gswitch@global:k init 1                // Follow the loudness, 0 to 1
  goutgain@global:k init 1               // Level, 0 to 2
  endif

endin

instr 1
  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL

  fftsize:k init 1024

  shift:k = tonek(gshift, 10)
  kscale:k = tonek(gscale, 10)
  outgain:k = tonek(goutgain, 10)

  overlap:k = fftsize / 4
  winsize:k = fftsize

  igain:i = 1

  kSwitch:k = changed(fftsize, gform)
  if kSwitch=1 then
  reinit START
  endif

START:
  fsigL1:f = pvsanal(inL, i(fftsize), i(fftsize) / 4, i(fftsize), 1)
  fsigL2:f = pvshift(fsigL1, shift, glofreq, i(gform), igain)
  fsigL3:f = pvscale(fsigL2, kscale, i(gform), igain)

  fsigR1:f = pvsanal(inR, i(fftsize), i(fftsize) / 4, i(fftsize), 1)
  fsigR2:f = pvshift(fsigR1, shift, glofreq, i(gform), igain)
  fsigR3:f = pvscale(fsigR2, kscale, i(gform), igain)

  outL:a = pvsynth(fsigL3)
  outR:a = pvsynth(fsigR3)
  rireturn

  if gswitch == 1 then
  outL = balance(outL, inL * 0.8)
  outR = balance(outR, inR * 0.8)
  outL = outL * outgain
  outR = outR * outgain
  elseif gswitch == 0 then
  outL = outL * outgain
  outR = outR * outgain
  outL = clip(outL, 0, 0.95)
  outR = clip(outR, 0, 0.95)
  endif

  outs outL * 0.69, outR * 0.69
endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
