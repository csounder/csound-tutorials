<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-suppressed-memory-modern.csd: Suppressed Memory
// Choi. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)
Tab9@global:i = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Tab10@global:i = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

gdrysig@global:a init 0

instr 001
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  atk:i = p6
  rel:i = p7
  vibdel:i = p8
  moddpt:i = p9
  modfrq:i = p10
  harm:i = p11
  wetamt:i = p12
  dryamt:i = 1 - p12
  env:k = linen:k(amp + 10, atk, dur, rel)
  vibenv:k = linseg:k(0, vibdel, 1, dur - vibdel, 0.3)
  klfo:k = oscil:k(vibenv * moddpt, modfrq, 1)
  sig:a = buzz(env, frq + klfo, harm, 1)
  gdrysig = gdrysig + sig * wetamt
  outall (sig * dryamt) / 8623
endin

instr 002

  band:k = line:k(p5, p3, p6)
  env:a = linseg:a(0, p3 * 0.01, 1, p3 * 0.8, 0.6, 1.2, 0)
  anoise:a = rand:a(p4)
  abp:a = butterbp(anoise, 329.628, band)
  outall (abp * env) / 8623
endin

instr 003
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  atk:i = p7
  rel:i = p8
  atkfun:i = p9
  ndex1:i = p10
  ndex2:i = p11
  wetamt:i = p12
  dryamt:i = 1 - p12
  env:k = envlpx:k(amp, atk, dur, rel, atkfun, 0.7, 0.01)
  modswp:k = expon:k(ndex1, dur, ndex2)
  buzswp:k = expon:k(20, dur, 1)
  sig3:a = foscil(env, frq, 1, 1, modswp, fun)
  sig2:a = buzz(env, frq * 0.99, buzswp + 1, fun)
  sig1:a = pluck(amp * 0.5, frq * 0.5, frq, 0, 1)
  gdrysig = gdrysig + (sig1 + sig2 + sig3) * wetamt
  mix:a = sig1 + sig2 + sig3
  outall (mix * dryamt) / 8623
endin

instr 004
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  agrain:a = grain(amp, frq, 55, amp, 10, 0.05, 1, 3, 1)
  outall agrain / 8623
endin

instr 005
  revtime:i = p4
  areverb:a = reverb(gdrysig, revtime)
  outall (areverb + gdrysig) / 8623
  gdrysig = 0
endin
</CsInstruments>
<CsScore>
// Function  1 uses the GEN10 subroutine to compute a sine wave

//ins st dur amp frq  atk  rel lfodel lfodpth lfofrq harm1 reverb_amt
i 1   0  12  67  5.04 1.5  2.3 2      2.2     5.2    8     0
i 1   0  12  63  5.07 .9   2.4 1.5    2       6      5     0
i 1   0  12  65  5.11 2.01 2.5 .18    2.4     5      5     0
i 1   0  12  62  5.04 2.4  2.3 1.6    2.3     5.6    7     0
i 1   15 12  67  5.04 1.5  2.3 2      2       5.2    5     0
i 1   15 12  62  5.07 .9   2.4 1.5    2.1     6      5     0
i 1   15 12  64  5.11 1.81 2.5 .18    2       5      6     0
i 1   15 12  63  6.04 2.4  2.3 2.6    2.3     5.6    7     0
i 1   30 12  67  5.04 1.5  2.3 2      2.2     5.2    8     0
i 1   30 12  63  5.07 .9   2.4 1.5    2       6      5     0
i 1   30 12  65  5.11 2.01 2.5 .18    2.4     5      5     0
i 1   30 12  62  5.04 2.4  2.3 1.6    2.3     5.6    7     0

//ins st dur amp  xmin xmax
i 2   27 13  1750 0    667

//ins st dur amp frq  fun atk rel atkfun indx1 indx2 reverb_amt
i 3   0  32  45  4.07 1   10  6   10     10    60    .75
i 3   30 10  46  3.11 1   11  10  10     10    60    .75

// ins st dur amp frq

//ins st dur rt60
i 5   0  36  2
</CsScore>
</CsoundSynthesizer>
