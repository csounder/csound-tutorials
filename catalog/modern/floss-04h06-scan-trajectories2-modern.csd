<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04h06-scan-trajectories2-modern.csd: A Sine Read in Another Order
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, -5, .001, 8192, 1)

instr 1
  ndx:a = phasor:a(440)
  ndx = table:a(ndx * 8192, 1)  // read the table out of order!
  a1:a = table:a(ndx * 8192, 1)
  outs (a1 * 0.2) * 4.3, (a1 * 0.2) * 4.3
endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
