<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-aurora-4-modern.csd: Aurora A-tude 4: Watery Grains
// Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

grvbL@global:a init 0
grvbR@global:a init 0
gcombL@global:a init 0
gcombR@global:a init 0

gdata@global:i = ftgen(0, 0, 8192, -23, "test1.txt")

turnon 99
turnon 100
instr 1999                // the end
  event_i "e", 0, 49
endin

instr 3

  kmetro:k init 0.5

  trig:k = metro(kmetro)

  in1:k, in2:k, in3:k, in4:k, in5:k, in6:k, in7:k, in8:k, in9:k init 0
  index:k init 0
  if trig > 0 then
  in1 = table:k(index, gdata)
  in2 = table:k(index + 1, gdata)
  in3 = table:k(index + 2, gdata)
  in4 = table:k(index + 3, gdata)
  in5 = table:k(index + 4, gdata)
  in6 = table:k(index + 5, gdata)
  in7 = table:k(index + 6, gdata)
  in8 = table:k(index + 7, gdata)
  in9 = table:k(index + 8, gdata)
  index += 9
  endif

  kj5:k = jitter(10, 4, 8)
  kj6:k = jitter(2, 4, 8)
  dens6:k = in1 * 0.01    // sunspot number
  gdur9:k = in8 * 0.0005  // magnetic field change

  a1:a = grain(p4, p5 + kj5, p6 + dens6, p7, p8, p9 + gdur9, p10, p11, p12)

  outs (a1 * 0.4) * 2.8, (a1 * 0.4) * 2.8

  grvbL = grvbL + (a1 * 0.3)
  grvbR = grvbR + (a1 * 0.4)
  gcombL = gcombL + (a1 * 0.3)
  gcombR = gcombR + (a1 * 0.2)

endin

instr 99
  grvbL, grvbR reverbsc grvbL, grvbR, 0.85, 10000
  outs grvbL * 2.8, grvbR * 2.8
  clear grvbL, grvbR
endin

instr 100
  rvt:k = 3.5
  gcombL = comb(gcombL, rvt, 0.2)
  gcombR = comb(gcombR, rvt, 0.3)
  outs gcombL * 2.8, gcombR * 2.8
  clear gcombL, gcombR
endin
</CsInstruments>
<CsScore>
i 1999 0 49  // stops after 49 seconds

//              4.amp 5.frq  6.dns 7.amff  8.foff  9.gdrr  10.gfn  11.wfn  12.mgdur
i 3 10 36 0.1 800 8 0 10000 0.101 1 3 1  // shimmery water like
i 3 20 20 0.1 200 5 0 10000 0.005 1 3 1  // water like

i 3 0 5 0.25 5000 10 0 3000 0.05 1 3 1
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
</CsScore>
</CsoundSynthesizer>
