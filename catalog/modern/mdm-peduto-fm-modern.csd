<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-peduto-fm-modern.csd: FM in a Hall
// Alfonso Peduto. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab10@global:i = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

gsendL@global:a init 0
gsendR@global:a init 0
alwayson "reverber"
instr 1999  // the end
  event_i "e", 0, 11
endin

instr 1
  amp:i = 0.5
  cps:i = cpsmidinn(p4)
  vel:i = p5
  vel = 0.1 + (vel / 128)

  kline:k = line:k(0, 2, 3)
  dur:i = 1
  fun:i = 1
  atk:i = 0.23
  rel:i = 1
  atkfun:i = 10

  env:k = envlpx:k(vel, atk, dur, rel, atkfun, 0.7, 0.01)

  sig3:a = oscil:a(env, cps * 0.99, fun)
  sig2:a = oscil:a(env, cps * 1.01, fun)
  sig1:a = oscil:a(env, cps, fun)

  sig4:a = foscil(env, cps * 0.98, 1, 4, 5, fun)
  sig5:a = foscil(env, cps * 0.99, 1, 3, 2, fun)
  sig6:a = foscil(env, cps * 1.01, 1, 1, 1, fun)
  sig7:a = foscil(env, cps * 1.02, 1, 5, 4, fun)

  sig8:a = pluck(env, cps * 1.000001, cps * 1.0000001, fun, 1)
  sig9:a = pluck(env, cps * 0.9999999, cps * 0.999999, fun, 1)

  mix:a = (sig1 + sig2 + sig3) * 0.1 * kline + (sig4 + sig5 + sig6 + sig7) * kline * 0.3 + (sig8 + sig9) * 0.1
  outs mix, mix

  gsendL = gsendL + mix
  gsendR = gsendR + mix
  outs mix, mix

endin

instr reverber
  aL:a, aR:a reverbsc gsendL, gsendR, 0.85, 10000
  outs aL, aR
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .00885
i 1 0.6 0.66 55 .00708
i 1 1.2 0.66 60 .00797
i 1 1.8 0.66 63 .00752
i 1 2.4 0.66 67 .00841
i 1 3   0.66 72 .00974
i 1 3.6 0.66 70 .00797
i 1 4.2 1.32 67 .00708
i 1 5.4 3    48 .00752
i 1 5.4 3    60 .00752
i 1 5.4 3    63 .00752
i 1 5.4 3    67 .00752
</CsScore>
</CsoundSynthesizer>
