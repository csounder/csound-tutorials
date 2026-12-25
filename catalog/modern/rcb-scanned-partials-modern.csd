<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-scanned-partials-modern.csd: Partials Drive a Scanned String
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, .5, 64, .2)
Tab2@global:i = ftgen(2, 0, 128, -7, .2, 128, 5)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 16, 2, 56, 0, 56, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 6)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)

// scans.orc

instr 1
  a0:a = a(0)
  // scanu init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
  scanu 1, 0.01, 6, 2, 3, 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 1, 2
  // ar scans kamp,      kfreq,      ifntraj, id

  timpnt:k = line:k(0, p3, 1.15)
  freq:k, amp:k pvread timpnt, "hamlet.pvc", p4
  // a1  scans ampdb(p4), cpspch(p5), 7,       2
  a1:a = scans(amp * 1500, freq, 7, 2)
  outall a1 * 0.0098
endin

// scans.orc
</CsInstruments>
<CsScore>
// scans.sco
// Initial condition

// Masses

// Spring matrices

// Centering force

// Damping

// Initial velocity

// Trajectories

// Note list
i 1 0 4 8
i . . . 11
i . . . 6
i . . . 20
i . + 2 3
i . . . 6
i . . . 10

i 1 0 8 6.00
i 1 6 7 7.00

e
// scans.sco
</CsScore>
</CsoundSynthesizer>
