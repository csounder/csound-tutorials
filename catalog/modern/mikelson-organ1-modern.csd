<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-organ1-modern.csd: Small Tone Wheel Organ
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 8, 8, 8, 4, 0, 5, 0, 3, 0, 0, 0, 0, 0, 0, 0, 8)
Tab3@global:i = ftgen(3, 0, 256, 7, 0, 110, .3, 18, 1, 18, .3, 110, 0)
Tab4@global:i = ftgen(4, 0, 256, 7, 0, 80, .5, 16, 1, 64, 1, 16, .5, 80, 0)
Tab5@global:i = ftgen(5, 0, 1024, 8, -.8, 42, -.78, 100, -.7, 740, .7, 100, .78, 42, .8)

// tone wheel organ with rotating speaker
// mikelson

// tone wheel organ
instr 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  src:a = oscili:a(amp, fqc, 2)                         // organ source
  env:k = linseg:k(0, 0.01, 1, dur - 0.02, 1, 0.01, 0)  // envelope
  gsig1@global:a = src * env

endin

// tone wheel organ
instr 2

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  src:a = oscili:a(amp, fqc, 2)                         // organ source
  env:k = linseg:k(0, 0.01, 1, dur - 0.02, 1, 0.01, 0)  // envelope
  gsig2@global:a = src * env

endin

// tone wheel organ

instr 3

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  src:a = oscili:a(amp, fqc, 2)                         // organ source
  env:k = linseg:k(0, 0.01, 1, dur - 0.02, 1, 0.01, 0)  // envelope
  gsig3@global:a = src * env

endin

// rotating speaker
instr 4

  sep:i = 0.2

  sig:a = gsig1 + gsig2 + gsig3

  // distortion effect
  sig = sig / 40000
  aclip:a = tablei:a(sig, 5, 1, 0.5)
  aclip = aclip * 30000

  leslie:a delayr 0.02, 1

  // acceleration
  env:k = linseg:k(p4, p3 + 0.02, p5)

  // doppler effect
  oscl:k = oscil:k(1, env, 1, 0)
  oscr:k = oscil:k(1, env, 1, sep)
  dopl:k = 0.01 - oscl * 0.0002
  dopr:k = 0.012 - oscr * 0.0002
  left:a = deltapi(dopl)
  right:a = deltapi(dopr)
  delayw aclip

  // filter effect
  // divide into three frequency ranges for directional sound.

  // high pass
  lfhi:a = atone(left, 8000)
  rfhi:a = atone(right, 8000)
  lfhi = tone(lfhi, 12000)
  rfhi = tone(rfhi, 12000)

  // band pass
  lfmid:a = atone(left, 4000)
  rfmid:a = atone(right, 4000)
  lfmid = tone(lfmid, 8000)
  rfmid = tone(rfmid, 8000)

  // low pass
  lflow:a = tone(left, 4000)
  rflow:a = tone(right, 4000)

  flohi:k = oscil:k(1, env, 3, 0)
  frohi:k = oscil:k(1, env, 3, sep)
  flomid:k = oscil:k(1, env, 4, 0)
  fromid:k = oscil:k(1, env, 4, sep)

  // amplitude effect
  alosc:k = oscl * 0.1 + 1
  arosc:k = oscr * 0.1 + 1

  outs (lfhi * flohi + lfmid * flomid + lflow * alosc) / 32768, (rfhi * frohi + rfmid * fromid + rflow * arosc) / 32768
endin
</CsInstruments>
<CsScore>
// TONE WHEEL ORGAN WITH ROTATING SPEAKER
// BY HANS MIKELSON 2/12/97
// GEN FUNCTIONS
// SINUS

// TONE WHEEL ORGAN DRAWBARS
// Subfund fund sub 3rd 2nd harm 3rd harm 4th harm 5th harm 6th harm 8th harm

// LELIE FILTER ENVELOPES

// Distortion Table

// SCORE

t 0 600

// TONE WHEEL ORGAN
//  START DUR AMP  PITCH
i 1 0     18  6000 7.04
i 2 0     18  6000 7.11
i 3 0     18  6000 8.02
i 1 18    3   6000 7.04
i 2 18    3   6000 7.09
i 3 18    3   6000 8.01
i 1 21    3   6000 7.04
i 2 21    3   6000 7.11
i 3 21    3   6000 8.02
i 1 24    3   6000 7.04
i 2 24    3   6000 7.09
i 3 24    3   6000 8.01
i 1 27    24  6000 7.04
i 2 27    24  6000 7.08
i 3 27    24  6000 7.11

// ROTATING SPEAKER
//  START DUR  SPEEDI SPEEDF
i 4 0     18   .8     8
i 4 +     9    8      .8
i 4 .     24.1 .8     8
</CsScore>
</CsoundSynthesizer>
