<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-scan-lfo-echo-modern.csd: Scanned String with LFO, Echo and Reverb
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 256, 1)
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

gcmb@global:a init 0
grvb@global:a init 0

instr 1                // MIDI Controllable Scanner with ADSR, LFO & FX
  // init
  cps:k = cpsmidinn(p4)
  amp:i = 0.5 * p5 / 127
  // string mapping
  c21:k init 0.477717  // controller 21, .01 to 1
  c22:k init 0.519685  // controller 22, 0 to 1
  c23:k init -0.255906 // controller 23, -1 to .5
  c24:k init 0.456693  // controller 24, 0 to 1
  c25:k init 17.8819   // controller 25, 3 to 30
  // lfo mapping
  c26:k init 1.5748    // controller 26, 0 to 50
  c27:k init 5.90551   // controller 27, 0 to 150
  // fx mapping
  c28:k init 0.503937  // controller 28, 0 to 1

  // envelope & lfo
  env:k = mxadsr:k(0.5, 0.3, 0.8, 0.9)
  vib:k = lfo:k(c26, c27, 1)
  // scan
  a0:a = a(0)
  // icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu 1, 0.01, 6, 2, 3, 4, 5, c25, c21, c22, c23, 0.1, 0.3, c24, 0, a0, 0, 0
  a1:a = scans(amp * env, cps + vib, 7, 0, 4)
  a1 = clip(a1, 0, 1)
  outall a1 * 3.6
  // fx
  grvb = grvb + (a1 * c28)
  gcmb = gcmb + (a1 * c28)
endin

instr 198
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  acomb:a = comb(gcmb, time, loop, 0)
  outall (acomb * env) * 3.6
  gcmb = 0
endin

instr 199
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outall rvb * 3.6
  grvb = 0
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
// Sine
// NoteList

i 198 0 40 5   .5
i 199 0 40 6.6 .1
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
