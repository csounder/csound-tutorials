<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-scan-path-modern.csd: Scanned Synthesis: a Path through the String
// Christopher Saunders. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  ndx:a = phasor:a(440)
  a1:a = table:a(ndx * 8192, 1)
  outs (a1 * 0.2) * 4.2, (a1 * 0.2) * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
