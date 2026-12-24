<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-noise-reduction-modern.csd: Noise Reduction by Learning
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, -7, 0.006, 1024, 0.006)
Tab2@global:i = ftgen(2, 0, 1024, 2, 0)  // temp amp table

turnon 1
fsig2:f = pvsinit(1024, 256, 1024, 0)
instr 1999          // the end
  event_i "e", 0, 4
endin

instr 1
  learning:k init 0
  fftsize:i = 1024
  overlap:i = 256
  winsize:i = 1024
  wintype:i = 0

  ratio:k init 0    // ratio, 0 to 1
  kgain:k init 0.1  // gain, 0 to 0.1
  learn:k init 0    // learn, 0 to 1
  bypass:k init 0   // bypass

  ain:a = diskin2:a("fox.wav", 1, 0, 1) // the live input

  if bypass == 1 then
  aout:a = ain
  else
  fsig:f = pvsanal(ain, fftsize, overlap, winsize, wintype)
  ffilt:f = pvstencil(fsig, ratio, kgain, 1)
  aout = pvsynth(ffilt)
  endif

  outall aout * 0.85

  if learn == 1 then
  krms:k = rms(ain)
  if krms > 0.00000001 then
  learning = learning + 1
  flag:k = pvsftw(fsig, 2)
  vaddv 1, 2, 1024
  endif
  elseif learning > 0 then
  vmult 1, 1 / learning, 1024
  learning = 0
  endif

endin

instr 2             // clear mask table
  gin@global:i = ftgen(1, 0, 1024, 2, 0)
  turnoff
endin

instr 3             // mask white noise
  gin = ftgen(1, 0, 1024, -7, 0.006, 1024, 0.006)
  turnoff
endin
</CsInstruments>
<CsScore>
i 1999 0 4  // stops after 4 seconds

i 2 0 1
i 3 0 1
</CsScore>
</CsoundSynthesizer>
