<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-two-instruments-connected-modern.csd: One Instrument Bends Another
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

connect "bender", "bendout", "guitar", "bendin"

instr bender

  bend:k = line:k(p4, p3, p5)
  outletk "bendout", bend
endin

instr guitar

  bend:k = inletk("bendin")
  pch:k = 2^(bend / 12)
  sig:a = oscili:a(0.4, 440 * pch, 1)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i "guitar" 0 5  8.00
i "bender" 3 .2 -12  12
i "bender" 4 .1 -17  40
e
</CsScore>
</CsoundSynthesizer>
