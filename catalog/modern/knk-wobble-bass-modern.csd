<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-wobble-bass-modern.csd: Wobble Bass
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

g_cubicb@global:i = ftgen(0, 0, 512, 8, 0, 128, 1, 128, 0, 256, 0)

genvlpxrrise@global:i = ftgen(0, 0, 129, -7, 0, 128, 1)

g_cosine@global:i = ftgen(0, 0, 16384, 11, 1, 1)

opcode basswobbler(amp:k, cps:k, rate:k):a

  declick:a = envlpxr:a(1, 0.002, 0, genvlpxrrise, 1, 0.01)

  wobbler:k = oscil3(0.5, rate) + 0.5
  res1:a = gbuzz(amp, cps + jspline:k(cps * 0.00625, 0.2, 7.7), 8, 1, wobbler, g_cosine)
  res2:a = gbuzz(amp, (cps / 2) + jspline:k(cps * 0.00625, 2.5, 3), 8, 2, wobbler, g_cosine)
  res3:a = distort(res1, (wobbler + 0.1) * 2.3, g_cubicb)
  res:a = (res1 + (res2 * 2) + res3)
  res = res * declick

  xout res
endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  rate:k init 3     // Wobbles per second, 0.2 to 12
  send:k init 0.15  // Reverb, 0 to 1
  env:k = linen:k(amp, 0.02, p3, 0.08)
  kcps:k init icps
  sig:a = basswobbler(env * 0.5, kcps, rate)
  aL:a = sig
  aR:a = sig
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99            // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    0.4   36 90
i 1  0.5  0.2   36 75
i 1  0.75 0.2   48 85
i 1  1    0.4   36 80
i 1  1.5  0.4   39 100
i 1  2    0.4   31 90
i 1  2.5  0.4   36 75
i 1  3    0.4   43 85
i 1  3.5  0.9   34 80
i 1  4.5  0.4   36 100
i 1  5    0.2   48 90
i 1  5.25 0.4   36 75
i 1  5.75 0.4   39 85
i 1  6.25 0.4   41 80
i 1  6.75 0.4   43 100
i 1  7.25 3     36 90
i 99 0    12.75
e
</CsScore>
</CsoundSynthesizer>
