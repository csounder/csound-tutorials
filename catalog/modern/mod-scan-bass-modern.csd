<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-bass-modern.csd: A Scanned Bass
// David Akbari. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, .5, 64, .6, 64, .5)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 1)
Tab5@global:i = ftgen(5, 0, 128, -7, .8, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, 1, 128, 1)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 32, 64, 64, 96, 32)

instr 2  // scanned synth bass

  // init

  iinit:i = 1
  rate:i = 0.01
  fnvel:i = 6
  fnmass:i = 2
  fnstif:i = 3
  fncentr:i = 4
  fndamp:i = 5
  mass:k = 1
  stif:k = 0.1
  centr:k = 0.1
  damp:k = -0.1
  left:i = 0.1
  right:i = 0.5
  pos:k = 0
  strn:k = 0
  disp:i = 1
  id:i = 2
  a0:a = a(0)

  mkey:i = p4
  frq:i = (440.0 * exp(log(2.0) * ((mkey) - 69.0) / 12.0))

  // synth

  scanu iinit, rate, fnvel, fnmass, fnstif, fncentr, fndamp, mass, stif, centr, damp, left, right, pos, strn, a0, disp, id

  kenv:k = expon:k(1, 1, 0.001)
  a1:a = scans(ampdb(76), frq, 7, 2)

  kexp:k = expon:k((frq * 2), 1, 220)
  lpf:a = rezzy(a1, kexp, 0.7)

  mix:a = lpf * kenv

  lp2:a = butlp(mix, 1024)
  aenv:a = linseg:a(0, 0.02, 1, 1 - 0.05, 1, 0.02, 0, 0.01, 0)

  outs (lp2 * aenv) / 74473, (lp2 * aenv) / 74473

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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
