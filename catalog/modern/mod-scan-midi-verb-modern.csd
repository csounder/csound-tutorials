<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-midi-verb-modern.csd: Scanned MIDI 4: With Echo and Reverb
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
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
  amp:i = 10000 * p5 / 127
  // string mapping
  c16:k init 0.505     // controller 20, .01 to 1
  c17:k init 0.5       // controller 21, 0 to 1
  c18:k init -0.25     // controller 22, -1 to .5
  c19:k init 0.5       // controller 23, 0 to 1
  c73:k init 10.55     // controller 24, 1.1 to 20
  // lfo mapping
  c75:k init 50        // controller 25, 0 to 100
  c76:k init 25        // controller 26, 0 to 50
  c72:i = 2.5          // controller 27, 0 to 5
  // fx mapping
  c78:k init 0.503937  // controller 1, 0 to 1
  c77:k init 0.787402  // controller 7, 0 to 1
  // envelope & lfo
  env:k = mxadsr:k(0.1, 0.3, 0.6, 0.3)
  vib:k = lfo:k(c75, c76, int(c72))
  // scan
  a0:a = a(0)
  // icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu 1, 0.01, 6, 2, 3, 4, 5, c73, c16, c17, c18, 0.1, 0.3, c19, 0, a0, 0, 0
  a1:a = scans(amp * env, cps + vib, 7, 0, 4)
  a1 = clip(a1, 0, 32768)
  outall a1 / 8623
  // fx
  grvb = grvb + (a1 * c78)
  gcmb = gcmb + (a1 * c77)
endin

instr 198
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  acomb:a = comb(gcmb, time, loop, 0)
  outall (acomb * env) / 8623
  gcmb = 0
endin

instr 199
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outall rvb / 8623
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

i 198 0 60 5   .5
i 199 0 60 6.6 .1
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
