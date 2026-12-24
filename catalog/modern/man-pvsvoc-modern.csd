<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsvoc-modern.csd: Vocoder
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// additions by Richard Boulanger

gsaw@global:i = ftgen(1, 0, 2048, 10, 1, 0.5, 0.3, 0.25, 0.2) // sawtooth-like

instr 1

  sig:a = diskin:a("fox.wav", 1, 0, 1)
  // asig inch 1 ;uncomment for live input signal
  frq:k = line:k(350, p3, 50)
  syn:a = poscil:a(0.3, frq, gsaw)                        // excitation signal, dropping in frequency
  famp:f = pvsanal(sig, 1024, 256, 1024, 1)               // analyse in signal
  fexc:f = pvsanal(syn, 1024, 256, 1024, 1)               // analyse excitation signal
  ftps:f = pvsvoc(famp, fexc, 1, 1)                       // cross it
  tps:a = pvsynth(ftps)                                   // synthesise it
  outs tps * 0.89, tps * 0.89

endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
