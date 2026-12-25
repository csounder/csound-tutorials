<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-choir-scanned-modern.csd: Two Ways to Scan a Choir
// Paris Smaragdis. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab14@global:i = ftgen(14, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab17@global:i = ftgen(17, 0, 128, -23, "spiral-8x16x128x2x1over2")
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab13@global:i = ftgen(13, 0, 16384, -23, "cylinder-128x8")

// Paris Smaragdis Models
// Plain scanned syntnesis
instr 1
  a0:a = soundin("perotin.aif")
  a0 = a0 * 32768
  a0 = a0 / 30000
  scanu 1, 0.01, 6, 2, 3, 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 1, 0
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 0)
  outall a1 / 273067
endin

// Scan synthesis with audio injection and dual scan paths
instr 2
  amp:i = ampdb(p4)
  amp = amp * 0.5
  a0:a = soundin("perotin.aif")
  a0 = a0 * 32768
  a0 = a0 / 30000
  scanu 1, 0.01, 6, 2, 13, 14, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a0, 1, 0
  a1:a = scans(amp, cpspch(p5), 7, 0)
  a2:a = scans(amp, cpspch(p5) * 1.01, 17, 0)
  outall (a1 + a2 + (a0 * 0.1)) / 273067
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Centering force
// Damping
// Initial velocity
// Trajectories
// Spring matrices

// Note list
i 1 0 6  86 6.00
i 1 7 10 86 7.00
s
i 2 0 6  63 6.00
i 2 7 10 63 7.00
e
</CsScore>
</CsoundSynthesizer>
