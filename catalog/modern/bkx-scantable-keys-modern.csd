<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-scantable-keys-modern.csd: scantable on the Keyboard
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// scantable.orc
// Initialize the global variables.
// Table #1 - initial position
git1@global:i = ftgen(1, 0, 128, 7, 1, 64, 0.01, 64, 4)
// Table #2 - masses
git2@global:i = ftgen(2, 0, 128, -7, 0.1, 128, 1)
// Table #3 - stiffness
git3@global:i = ftgen(3, 0, 128, -7, 100, 64, 1, 64, 1000)
// Table #4 - damping
git4@global:i = ftgen(4, 0, 128, -7, 0.1, 128, 1)
// Table #5 - initial velocity
git5@global:i = ftgen(5, 0, 128, -7, 1, 128, 100)

// Instrument #1.
instr 1
  amp:i = 0.5 * p5 / 127
  pch:i = cpsmidinn(p4)
  env:k = madsr:k(0.1, 0.12, 0.68, 0.3)
  pos:i = 1
  mass:i = 2
  stiff:i = git3
  damp:i = 4
  vel:i = 5
  a1:a = scantable(amp, pch, git1, git2, git3, git4, git5)
  a2:a = dcblock(a1)
  outall a2 * env
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
