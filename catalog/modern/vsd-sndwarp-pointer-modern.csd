<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-sndwarp-pointer-modern.csd: Virtual Sound: Point at a Place in the Sound
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 9, .5, 1, 0)
Tab2@global:i = ftgen(2, 0, 262144, 1, "virtualsound_voice.wav", 0, 0, 0)

// sndwrp3.orc
instr 1
  windfun:i = 1                 // envelope window
  sampfun:i = 2                 // table with sampled sound
  beg:i = 0
  windsize:i = 2000
  windrand:i = 400
  overlap:i = 10
  resamp:a = line:a(1, p3, p5)  // the last resampling factor
  env:k = line:k(1, p3, 0.1)
  timemode:i = 1
  time:a = line:a(0, p3, p4)    // the end of the reading, in seconds
  sig1:a, sig2:a, cmp1:a, cmp2:a sndwarpst 1, time, resamp, sampfun, beg, windsize, windrand, overlap, windfun, timemode
  bal1:a = balance(sig1, cmp1)
  bal2:a = balance(sig2, cmp2)
  outs bal1 * 1.01, bal2 * 1.01
endin
</CsInstruments>
<CsScore>
// the score of the book reads 10 seconds of sound in 2. More speeds are added here
i 1 0    2 3 2
i 1 2.5  6 3 1
i 1 9    6 3 .5
i 1 15.5 6 1 1.5
e
</CsScore>
</CsoundSynthesizer>
