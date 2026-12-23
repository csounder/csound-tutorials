<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2815-modern.csd: A Changing Spectral Envelope
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
OneBin@global:i  = ftgen(2, 0, 512, 7, 0, 100, 0, 1, 1, 1, 0, 410, 0)  // one component
Lowpass@global:i = ftgen(3, 0, 512, 5, 1, 256, .001, 256, .001)  // lowpass
Notch@global:i   = ftgen(4, 0, 512, 5, 1, 256, .001, 256, 1)  // notch

instr 2815                                   // vpvoc
  tableseg OneBin, p3 * 0.5, Lowpass, p3 * 0.5, Notch
  outall(vpvoc(line:k(0, p3, p4), 1, "hellorcb.pvx") * 1.1)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  srcdur
i 2815  0     10   2.28
</CsScore>
</CsoundSynthesizer>
