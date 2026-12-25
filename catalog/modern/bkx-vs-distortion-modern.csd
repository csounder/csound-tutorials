<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-distortion-modern.csd: Virtual Sound: Nonlinear Distortion
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  frq:i = cpspch(p5)
  amp:i = ampdb(p4)
  env:k = linen:k(0.5, p3 / 2, p3, p3 / 2)  // envelope (amp ranges 0 to .5)
  a1:a = oscil:a(env, frq, 1)               // sinusoid (oscillates between -.5 and .5)

  // waveshaping

  a2:a = table:a(a1, 2, 1, 0.5)             // a1=input signal
  // 2=waveshaper table number
  // 1= index mode (normalized)
  // .5 offset added to the input signal
  a2 = a2 * amp

  // beside using alternated coefficient signs, as suggested in the text,
  // to avoid the DC offset we can also use a highpass filter, such that
  // the DC component is eliminated (or attenuated) at the beginning and at the
  // ending of the note - to that aim, cancel the semicolon in the following
  // line and use aout as the ouput signal, not a2.

  // aout atone a2, 30

  outall a2 / 11703
endin
</CsInstruments>
<CsScore>
// dnl.sco
// EXAMPLE 1: first 5 harmonics have the same amplitude
//              xmin/xmax xamp   coefficients
f 2 0 4096 13 1 1 0 1 1 1 1 1
i 1 0 3 80 7
// EXAMPLE 2:
// to attenuate the DC offset, use alternated, positive and negative, signs:
f 2 3 4096 13 1 1 0 1 -1 -1 1 1
i 1 3 3 80 7
// EXAMPLE 3: odd harmonics only, resuling in a square wave
// (graphically this is not a square wave, as the harmonics are not in phase)
f 2 6 4096 13 1 1 0 1 0 .33 0 .2 0 .14 0 .11 0 .09 0 .0769 0 .067 0 .0588
i 1 6 3 80 7
</CsScore>
</CsoundSynthesizer>
