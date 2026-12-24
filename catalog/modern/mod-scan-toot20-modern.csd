<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot20-modern.csd: Scanned Toot 20: scantable
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// scantable.orc
// Initialize the global variables.
// Table #1 - initial position
git1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
// Table #2 - masses
git2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
// Table #3 - stiffness
git3@global:i = ftgen(3, 0, 128, -7, 0, 64, 100, 64, 0)
// Table #4 - damping
git4@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)
// Table #5 - initial velocity
git5@global:i = ftgen(5, 0, 128, -7, 0, 128, 0)

// Instrument #1.
instr 1
  amp:k init 20000
  pch:k init 220
  pos:i = 1
  mass:i = 2
  stiff:i = 3
  damp:i = 4
  vel:i = 5
  a1:a = scantable(amp, pch, pos, mass, stiff, damp, vel)
  a2:a = dcblock(a1)
  outall a2 / 32768
endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for ten seconds.
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
