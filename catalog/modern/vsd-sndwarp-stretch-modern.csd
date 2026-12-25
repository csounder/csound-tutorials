<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-sndwarp-stretch-modern.csd: Virtual Sound: Bend Time and Pitch
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 9, .5, 1, 0)  // half sine wave period
Tab2@global:i = ftgen(2, 0, 131072, 1, "virtualsound_voice.wav", 0, 0, 0)

// sndwrp1.orc
instr 1
  windfun:i = 1  // envelope window
  sampfun:i = 2  // table with sampled sound
  beg:i = 0
  windsize:i = 2000
  windrand:i = 400
  overlap:i = 10
  timemode:i = 0
  warp:a = line:a(1, p3, 0.1)
  resamp:a = line:a(1, p3, 2)
  env:k = line:k(1, p3, 0.1)

  sig:a sndwarp env, warp, resamp, sampfun, beg, windsize, windrand, overlap, windfun, timemode
  outall sig * 0.305
endin
</CsInstruments>
<CsScore>
// sndwrp1.sco
i 1 0   2
i 1 2.5 6
i 1 9   12
</CsScore>
</CsoundSynthesizer>
