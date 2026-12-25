<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-scan-one-note-modern.csd: Scanned Toot: Slow and Low
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, -7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, .1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128.matrix")
Tab4@global:i = ftgen(4, 0, 128, -7, .001, 128, .1)
Tab5@global:i = ftgen(5, 0, 128, -7, 10, 128, .1)
Tab6@global:i = ftgen(6, 0, 128, -7, .01, 128, .001)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 64, 127, 64, .001)

instr 1

  a0:a = a(0)
  // scanu init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
  scanu 1, 0.01, 6, 2, 3, 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 1, 2
  // ar scans kamp,      kfreq,      ifntraj, id
  sig:a = scans(ampdb(p4), cpsmidinn(p5), 7, 2)
  sig = dcblock2(sig)
  sig = lowpass2(sig, 5000, 1)
  sig = clip(sig, 0, 0.5)
  outall sig * 2.3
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
i 1 0 4 -6 24
i 1 4 4 -6 48
i 1 8 6 -6 60
e
</CsScore>
</CsoundSynthesizer>
