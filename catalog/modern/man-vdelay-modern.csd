<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vdelay-modern.csd: Delay That Moves
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1

  ims:i = 100                           // maximum delay time in msec
  aout:a = poscil:a(0.8, 220, 1)        // make a signal
  a2:a = poscil3:a(ims / 2, 1 / p3, 1)  // make an LFO
  a2 = a2 + ims / 2                     // offset the LFO so that it is positive
  sig:a = vdelay(aout, a2, ims)         // use the LFO to control delay time
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 5

e
</CsScore>
</CsoundSynthesizer>
