<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-blur-guitar-modern.csd: Blur a Guitar
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "guitar.wav", 0, 0, 0)

// Esempio Cap.11.6_blur

instr 1

  // analisi e controllo pitch,velocitâ¡ di lettura
  amp:k = 1
  speed:k = randomi:k(0.9, 2, 1)
  kpitch:k = randomi:k(0.9, 1.1, 20)
  file:i = 1

  fsig:f = pvstanal:f(speed, amp, kpitch, file)

  // blur
  blurtime:k = transeg:k(0.1, p3 * 0.25, -2, 0.9, p3 * 0.75, 2, 0.1)

  fftblur:f = pvsblur(fsig, blurtime, 1)

  // risintesi
  aout:a = pvsynth(fftblur)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
