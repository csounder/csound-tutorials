<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-schedulek-modern.csd: Notes in the Middle of a Note
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0.9, 0.8, 0.7, 0.6)

// By Stefano Cucchi 2024

instr 1

  freqnote:k = randomh:k(0.1, 6.3, 2)
  kTrigger:k = metro(freqnote)
  if kTrigger == 1 then

  schedulek 10, 0, 0.1  // call the instrument
  endif

endin

instr 10

  a1:a = oscili:a(0.2, 440, 2)
  outs a1 * 4.3, a1 * 4.3

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
