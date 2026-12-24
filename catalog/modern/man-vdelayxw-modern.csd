<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vdelayxw-modern.csd: Move the Write Head
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  ims:i = 0.5                            // maximum delay time in seconds
  iws:i = 1024                           // best quality
  adl:a = a(0.5)                         // delay time
  sig:a = diskin2:a("flute.aiff", 0.5, 0, 1) // loop flute.aiff at half speed
  a2:a = poscil3:a(0.2, 0.1, 1)          // make an LFO, 1 cycle per 2 seconds
  adl = a2 + ims / 2                     // offset the LFO so that it is positive
  aout:a = vdelayxw(sig, adl, ims, iws)  // use the LFO to control delay time
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
