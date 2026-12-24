<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-butterhp-modern.csd: Butterworth High-Pass
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                       // White noise

  sig:a = rand:a(0.5)
  outs sig, sig

endin

instr 2                       // filtered noise

  sig:a = rand:a(0.6)
  ahp:a = butterhp(sig, 500)  // pass frequencies above 500 Hz
  outs ahp, ahp

endin
</CsInstruments>
<CsScore>
i 1 0   2
i 2 2.5 2
e
</CsScore>
</CsoundSynthesizer>
