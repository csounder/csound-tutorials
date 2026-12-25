<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-blurred-modern.csd: Blur the Voice
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  fftsize:i = 1024

  wtype:i = 1                // cleaner with hanning window
  blur:k = line:k(0, p3, 1)  // blurtime
  mdel:i = p4                // max blurtime

  // asig  in
  // asig,asig2 diskin "1bow7.aif",1
  sig:a, sig2:a diskin "hamlet-stereo.aif", 1
  // asig,asig2 diskin "rodLong.aif",1
  fsig:f = pvsanal(sig, fftsize, fftsize / 4, fftsize, wtype)
  ftps:f = pvsblur(fsig, blur, mdel)
  tps:a = pvsynth(ftps)

  outs tps * 3.1, tps * 3.1
endin
</CsInstruments>
<CsScore>
i 1 0  6 .1
i 1 7  6 .3
i 1 14 6 .5
i 1 21 6 .8
</CsScore>
</CsoundSynthesizer>
