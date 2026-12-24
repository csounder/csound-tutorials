<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zsandpaper-modern.csd: Sandpaper Blocks
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  dmp:i = p4
  a1:a = line:a(2, p3, 2)              // preset amplitude increase
  a2:a = sandpaper(1, 0.01, 128, dmp)  // sandpaper needs a little amp help at these settings
  sig:a = product:a(a1, a2)            // increase amplitude
  outs sig * 0.74, sig * 0.74

endin
</CsInstruments>
<CsScore>
i 1 0 1 0.5
i 1 + 1 0.95

e
</CsScore>
</CsoundSynthesizer>
