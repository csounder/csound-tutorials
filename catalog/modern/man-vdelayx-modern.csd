<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vdelayx-modern.csd: Delay That Moves, High Quality
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  ims:i = 0.5                           // maximum delay time in seconds
  iws:i = 1024                          // window size
  adl:a = a(0.5)                        // delay time
  sig:a = diskin2:a("fox.wav", 1, 0, 1) // loop fox.wav
  a2:a = poscil:a(0.2, 0.2, 1)          // make an LFO
  adl = a2 + ims / 2                    // offset the LFO so that it is positive
  aout:a = vdelayx(sig, adl, ims, iws)  // use the LFO to control delay time
  outs aout * 0.85, aout * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
