<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-snd-warp-modern.csd: Sndwarp: Time and Pitch Apart
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// waveform used for granulation
gSound@global:i = ftgen(1, 0, 0, 1, "ClassGuit.wav", 0, 0, 0)

// window function - used as an amplitude envelope for each grain
// (first half of a sine wave)
gWFn@global:i = ftgen(2, 0, 16384, 9, 0.5, 1, 0)

instr 1
  amp:k = 0.1
  timewarp:k = expon:k(p4, p3, p5) // amount of time stretch, 1=none 2=double
  resample:k = line:k(p6, p3, p7)  // pitch change 1=none 2=+1oct
  fn1:i = gSound                   // sound file to be granulated
  fn2:i = gWFn                     // window shaped used to envelope every grain
  beg:i = 0
  wsize:i = 3000                   // grain size (in sample)
  randw:i = 3000                   // randomization of grain size range
  overlap:i = 50                   // density
  timemode:i = 0                   // 0=stretch factor 1=pointer
  SigL:a, SigR:a sndwarpst amp, timewarp, resample, fn1, beg, wsize, randw, overlap, fn2, timemode
  outs SigL, SigR
endin
</CsInstruments>
<CsScore>
// p4, p5 = stretch factor (or pointer) at the beginning and the end, p6, p7 = resample at the beginning and the end
i 1 0    8 1 1  1 1    "No time stretch. No pitch shift."
i 1 8.5  8 2 2  1 1    "Time stretch x 2."
i 1 17   8 1 20 1 1    "The time stretch grows from x 1 to x 20."
i 1 25.5 8 1 1  2 2    "One octave higher."
i 1 34   8 1 1  4 0.25 "The pitch glides from two octaves up to two octaves down."
e
</CsScore>
</CsoundSynthesizer>
