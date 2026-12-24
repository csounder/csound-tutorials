<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a13-hsboscil-modern.csd: A Tone with No Bottom
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
// hanning window
gWindow@global:i = ftgen(0, 0, 1024, -19, 1, 0.5, 270, 0.5)
// a complex pseudo inharmonic waveform (partials scaled up X 100)
gWave@global:i = ftgen(0, 0, 262144, 9, 100, 1.000, 0, 278, 0.500, 0, 518, 0.250, 0, 816, 0.125, 0, 1166, 0.062, 0, 1564, 0.031, 0, 1910, 0.016, 0)

instr 1                                  // demonstration of hsboscil
  Amp:k = 0.3
  kTone:k = rspline:k(-1, 1, 0.05, 0.2)  // randomly shift spectrum up and down
  Brite:k = rspline:k(-1, 3, 0.4, 2)     // randomly shift masking window up and down
  BasFreq:i = 200                        // base frequency
  OctCnt:i = 3                           // width of masking window
  Sig:a = hsboscil(Amp, kTone, Brite, BasFreq, gSine, gWindow, OctCnt)
  outall Sig
endin

instr 2                                  // frequency shifting added
  Amp:k = 0.3
  kTone:k = 0                            // spectrum remains static this time
  Brite:k = rspline:k(-2, 5, 0.4, 2)     // randomly shift masking window up and down
  BasFreq:i = 75                         // base frequency
  OctCnt:i = 6                           // width of masking window
  Sig:a = hsboscil(Amp, kTone, Brite, BasFreq, gSine, gWindow, OctCnt)
  // frequency shift the sound
  fshift:k = -357                        // amount to shift the frequency
  areal:a, aimag:a hilbert Sig           // hilbert filtering
  asin:a = poscil:a(1, fshift, gSine, 0) // modulating signals
  acos:a = poscil:a(1, fshift, gSine, 0.25)
  Sig = (areal * acos) - (aimag * asin)  // frequency shifted signal
  outall Sig
endin

instr 3                                  // hsboscil using a complex waveform
  Amp:k = 0.3
  kTone:k = rspline:k(-1, 1, 0.05, 0.2)  // randomly shift spectrum up and down
  Brite:k = rspline:k(-3, 3, 0.1, 1)     // randomly shift masking window
  BasFreq:i = 200
  Sig:a = hsboscil(Amp, kTone, Brite, BasFreq / 100, gWave, gWindow)
  Sig2:a = hsboscil(Amp, kTone, Brite, (BasFreq * 1.001) / 100, gWave, gWindow)
  outall Sig + Sig2                      // mix signal with 'detuned' version
endin
</CsInstruments>
<CsScore>
i 1 0  14
i 2 15 14
i 3 30 14
e
</CsScore>
</CsoundSynthesizer>
