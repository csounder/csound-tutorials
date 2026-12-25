<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-scanned-lfo-modern.csd: Scanned String with an LFO
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 4, 256, 2)
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 2, 128, 2)
Tab6@global:i = ftgen(6, 0, 128, -7, .0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -5, 1, 128, 128)
Tab3@global:i = ftgen(3, 0, 16384, -23, "torus-128x8")

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127
  c16:k init 0.318661  // controller 10, .01 to .5
  c17:k init 1.24173   // controller 11, .1 to 3
  c18:k init 0.246457  // controller 12, -.1 to 1
  c19:k init 0.275591  // controller 13, 0 to 1
  c73:k init 3.41732   // controller 14, 2 to 5
  // lfo
  c75:k init 39.3701   // controller 15, 0 to 100
  c76:k init 0.472441  // controller 16, 0 to 20
  c72:i = 1.37795      // controller 17, 0 to 5
  // adsr
  c80:i = 0.282835     // controller 7, .01 to 1
  c81:i = 0.516693     // controller 1, .01 to 1

  env:k = mxadsr:k(c80, c81, 0.6, 0.2)
  vib:k = lfo:k(c75, c76, int(c72))
  a0:a = a(0)
  // icondfunc, scnrat,ivelf,imasf,ispgmatrxf,icntrf,idampf,kmas,kspgstf,kcntr,kdamp,ilplkpos,irplkpos,kpos,kstrngth,ain,disp,id
  scanu -1, 0.05, 6, 2, 3, 4, 5, c73, c16, c17, c18, 0.1, 0.3, c19, 0, a0, 0, 0
  a1:a = scans(amp, cps + vib, 7, 0)
  outall (a1 * env) / 32768
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Centering force
// Damping
// Initial velocity
// Trajectory
// Spring matrix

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
