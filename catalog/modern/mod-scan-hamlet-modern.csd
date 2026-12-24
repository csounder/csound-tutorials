<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-hamlet-modern.csd: Hamlet Shakes the String
// Richard Boulanger, after Paris Smaragdis. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab33@global:i = ftgen(33, 0, 16384, -23, "cylinder-128x8")
Tab44@global:i = ftgen(44, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab77@global:i = ftgen(77, 0, 128, -23, "spiral-8x16x128x2x1over2")

instr 2
  amp:i = ampdb(p4)
  amp = amp * 0.5
  a0:a = soundin("sp_hamlet.aif")
  a0 = a0 * 32768
  // a0    in
  a1:a = a0 / 20000
  scanu 1, 0.01, 6, 2, 33, 44, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a1, 1, 0
  a2:a = scans(amp, cpspch(p5), 7, 0)
  a3:a = scans(amp, cpspch(p5) * 1.01, 77, 0)
  outall (a3 + a2 + (a0 * 0.26)) / 32768
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Spring matrices
// Centering force
// Damping
// Initial velocity
// Trajectories

// Note list
i 2 0  5 63 6.00
i 2 6  5 60 7.00
i 2 10 5 60 8.00
i 2 14 7 60 5.00
</CsScore>
</CsoundSynthesizer>
