<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-mono-fm-modern.csd: One FM Voice with Detune
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .8, .3)  // SINE ish
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, -1)  // SAW
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // SQUARE

gOutL@global:a init 0
gOutR@global:a init 0

alwayson 2
instr 1999             // the end
  event_i "e", 0, 12
endin

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127

  FreqCC:k init 101.6  // controller 7, 0 to 127

  rvbgain:i = 0.5

  ifn:i = 1            // WAVE: 1=Sineish 2=SAW 3=SQUARE

  JitAmt:k = 1.5
  cpsMin:k = 0.3
  cpsMax:k = 1
  Jit1:k = jitter(JitAmt, cpsMin, cpsMax)

  detune:k = 0.015

  rndphs1:i = random:i(0, 1)

  // icps = cpsmidinn(p4)
  // iamp = p5/127
  Attack:i = 2         // seconds
  iRelease:i = 1       // seconds
  ndx:k = line:k(0, 10, 20)
  rvbgain = 0.8

  Env:a = linsegr:a(0, Attack, amp, 10, amp / 6, iRelease, 0)
  a1:a = foscil(Env / 8, cps, 1, 2, ndx)

  icf:i = 20000
  att:i = 0.1
  dec:i = 2
  slev:i = icf / 40
  rel:i = 0.1
  res:k = 0.1
  kcf:k = linsegr:k(0.01, att, icf, dec, slev, rel, 0.001)

  // aFilt1  moogvcf2 a1, kcf, kres

  kgainslider:k = gainslider(FreqCC)
  scaled:k = scale2:k(kgainslider, 20, 20000, 0, 1, 0.08)

  Filt2:a = moogvcf2(a1, scaled, 0.1)

  outs Filt2, Filt2

  gOutL = gOutL + (Filt2 * rvbgain)
  gOutR = gOutR + (Filt2 * rvbgain)

endin

instr 2

  // reverb

  rvbtime:i = 0.9

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL, aR

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds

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
</CsScore>
</CsoundSynthesizer>
