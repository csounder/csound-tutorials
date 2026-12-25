<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-aurora-1-modern.csd: Aurora A-tude 1: Beating Sines
// Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

grvbL@global:a, grvbR@global:a init 0

gdata@global:i = ftgen(0, 0, 8192, -23, "test1.txt")

turnon 99
instr 1999            // the end
  event_i "e", 0, 39
endin

instr 1

  index:k init 0
  in1:k, in2:k, in3:k, in4:k, in5:k, in6:k, in7:k, in8:k, in9:k init 0

  kmetro:k init 0.81  // data read rate (slow)

  trig:k = metro(kmetro)

  if trig > 0 then
  in1 = table:k(index, gdata)
  in2 = table:k(index + 1, gdata)
  in4 = table:k(index + 3, gdata)
  in5 = table:k(index + 4, gdata)
  in6 = table:k(index + 5, gdata)
  in7 = table:k(index + 6, gdata)
  index += 9
  endif

  a1:a = oscil:a(1, in1 * 3, 1)
  a2:a = oscil:a(1, in2 * 4, 1)
  a3:a = oscil:a(1, in4 * 5, 1)
  a4:a = oscil:a(1, in5 * 3, 1)
  a5:a = oscil:a(1, in6 * 4, 1)
  a6:a = oscil:a(1, in7 * 5, 1)

  sigL:a = (a1 + a2 + a3) * 0.12
  sigR:a = (a4 + a5 + a6) * 0.12

  outs sigL * 3, sigR * 3

  grvbL = grvbL + (sigL * 0.32)
  grvbR = grvbR + (sigR * 0.32)

endin

instr 99
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 3, grvbR * 3
  clear grvbL, grvbR
endin
</CsInstruments>
<CsScore>
i 1999 0 39  // stops after 39 seconds
i 1 0 36
</CsScore>
</CsoundSynthesizer>
