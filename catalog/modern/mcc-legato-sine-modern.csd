<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-legato-sine-modern.csd: Legato with a Sine
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // .8 .3 ; SINE ish
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, -1)  // SAW
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // SQUARE

gOutL@global:a init 0
gOutR@global:a init 0

alwayson 3

// instrument will be triggered by keyboard widget
instr 1999                                    // the end
  event_i "e", 0, 8
endin

instr 1

  gFreqCC@global:k init 63.5                  // controller 70, 0 to 127
  gMdwhl@global:k init 0                      // controller 1, 0 to 127
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127
  gamp@global:i = amp
  gcps@global:k = cps                         // set global variable for oscillator frequency to MIDI freq.
  // coexisting notes are piled up so that the lasat note played will dictate the value of gkcps

  // only turn instr 2 on for the first note of a legato phrase
  if active:i(p1) == 1 then
  turnon 2
  endif

endin

instr 2

  rvbgain:i = 0.1

  kGS:k = gainslider(gMdwhl)
  Vibdpth:k = scale(kGS, 0.05, 0)

  Rate:k = 10
  RtRnge:k = scale(kGS, Rate, 0)
  Vib:k = poscil:k(Vibdpth, RtRnge)

  porttime:k = 0.02
  kport:k = porttime * linseg:k(0, 0.001, 1)  // change 0.05 for longer or shorter portamento times
  cps:k = portk(gcps, kport)
  Env:a = linsegr:a(0, 0.1, gamp, 4, gamp / 6, 0.1, 0)
  a1:a = poscil:a(Env, cps * (1 + Vib), 2)
  a1 *= linsegr:a(0, 0.01, 1, 0.01, 0)

  // filter

  icf:i = 15000 * gamp
  att:i = 0.1
  dec:i = 4
  slev:i = icf * 0.3
  rel:i = 0.1
  res:k = 0.1
  kcf:k = linsegr:k(0.01, att, icf, dec, slev, rel, 0.001)

  Filt1:a = moogladder(a1, kcf, res)

  kgainslider:k = gainslider(gFreqCC)
  scaled:k = scale2:k(kgainslider, 20, 20000, 0, 1, 0.01)

  Filt2:a = moogvcf2(Filt1, scaled, 0.1)

  outs Filt2 * 3.8, Filt2 * 3.8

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

  outs aL * 3.8, aR * 3.8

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
