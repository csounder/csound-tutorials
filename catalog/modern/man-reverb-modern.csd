<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-reverb-modern.csd: Reverb after Schroeder
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)  // sine

ga1@global:a init 0

instr 1

  sig:a = poscil:a(0.2, cpspch(p4), 1)
  outs sig * 0.81, sig * 0.81

  ga1 += sig  // add direct signal to global reverb

endin

instr 99      // (highest instr number executed last)

  rev:a = reverb(ga1, 1.5)
  outs rev * 0.81, rev * 0.81

  ga1 = 0     // clear
endin
</CsInstruments>
<CsScore>
i 1 0 0.1 7.00  // short sounds
i 1 1 0.1 8.02
i 1 2 0.1 8.04
i 1 3 0.1 8.06

i 99 0 6  // reverb runs for 6 seconds
e
</CsScore>
</CsoundSynthesizer>
