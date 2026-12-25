<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-flanger-basic-modern.csd: Virtual Sound: The First Flanger
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// flanger.orc
instr 1
  del:i = 0.008                             // delay time
  a1:a = soundin("virtualsound_voice.wav")  // input sound
  k1:k = oscil:k(del / 2, 0.2, 1)           // oscillator to control the delay time

  // variable delay
  a0:a delayr del
  ar1:a = deltapi(del / 2 + k1)
  delayw a1
  // fixed delay
  ar:a delayr del / 2
  delayw a1
  // variable+fixed
  aout:a = ar + ar1
  outall (aout / 2) * 2.7
endin
</CsInstruments>
<CsScore>
// flanger.sco
i 1 0 5
</CsScore>
</CsoundSynthesizer>
