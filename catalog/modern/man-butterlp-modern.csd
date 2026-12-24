<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-butterlp-modern.csd: Butterworth Low-Pass
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                        // White noise signal

  sig:a = rand:a(0.5)
  outs sig, sig

endin

instr 2                        // filtered noise

  sig:a = rand:a(0.7)
  alp:a = butterlp(sig, 1000)  // cutting frequencies above 1 KHz
  outs alp, alp

endin
</CsInstruments>
<CsScore>
i 1 0   2
i 2 2.5 2
e
</CsScore>
</CsoundSynthesizer>
