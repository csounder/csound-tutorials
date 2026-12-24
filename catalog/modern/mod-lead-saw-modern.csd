<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-lead-saw-modern.csd: A Lead with Glide and Vibrato
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .2)  // .3 ; SINE ish
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, -1)  // SAW
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // SQUARE
Tab4@global:i = ftgen(4, 0, 512, 7, 1, 512, -1)

gOutL@global:a init 0
gOutR@global:a init 0

alwayson 3

// instrument will be triggered by keyboard widget
instr 1999                                    // the end
  event_i "e", 0, 8
endin

instr 1

  gFreqCC@global:k init 101.6                 // controller 7, 0 to 127
  gMdwhl@global:k init 0                      // controller 1, 0 to 127
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127
  gamp@global:i = amp
  gcps@global:k = cps                         // set global variable for oscillator frequency to MIDI freq.
  // coexisting notes are piled up so that the lasat note played will dictate the value of gkcps
  // gkpb    init 0
  // midipitchbend gkpb, 0.5, 2
  gkpb@global:k = pchbend:k(1, 2)
  // gkpbs    scale2 gkpb, mtof(-2), mtof(2), -1, 1, 0.001

  // kcps  =  kcps+kpb

  // only turn instr 2 on for the first note of a legato phrase
  if active:i(p1) == 1 then
  turnon 2
  endif

endin

instr 2

  rvbgain:i = 0.2

  // kGS     gainslider gkMdwhl
  Mdwhl:k = scale2:k(gMdwhl, 0, 1, 0, 127, 0.01)
  Vibdpth:k = scale2:k(Mdwhl, 0, 0.05, 0, 1, 0.01)

  Rate:k = 10
  RtRnge:k = scale(Mdwhl, Rate, 0)
  Vib:k = poscil:k(Vibdpth, RtRnge)

  // oscillator

  ifn:i = 2

  porttime:k = 0.02
  kport:k = porttime * linseg:k(0, 0.001, 1)  // change 0.05 for longer or shorter portamento times
  cps:k = portk(gcps, kport)

  sus:i = 1
  Env:a = linsegr:a(0, 0.1, gamp, 4, gamp * sus, 0.1, 0)
  a1:a = poscil:a(Env, (cps + (cps * gkpb)) * (1 + Vib), ifn)
  a1 *= linsegr:a(0, 0.01, 1, 0.01, 0)

  // filter

  icf:i = 15000 * gamp
  att:i = 0.1
  dec:i = 4
  slev:i = icf * 1
  rel:i = 0.1
  res:k = 0.1
  kcf:k = linsegr:k(0.01, att, icf, dec, slev, rel, 0.001)

  Filt1:a = moogladder(a1, kcf, res)

  kgainslider:k = gainslider(gFreqCC)
  scaled:k = scale2:k(kgainslider, 150, 20000, 0, 1, 0.01)

  Filt2:a = moogvcf2(Filt1, scaled, 0.1)

  Vscaled:k = scale2:k(kgainslider, 0.5, 2, 0, 1, 0.01)

  outs (0.5 * (Filt2 * Vscaled)) * 3.9, (0.5 * (Filt2 * Vscaled)) * 3.9

  gOutL = gOutL + (Filt2 * rvbgain)
  gOutR = gOutR + (Filt2 * rvbgain)

  // when all MIDI notes (instr 1) have been released, turn this instrument off
  if active:k(1) == 0 then
  turnoff
  endif

endin

instr 3

  // reverb

  rvbtime:i = 0.7

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL * 3.9, aR * 3.9

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
