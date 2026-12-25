<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-data-grain-modern.csd: Data Plays Grains
// Joy Lee. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

gdata@global:i = ftgen(0, 0, 8192, -23, "zJoy-Data.txt")

grvbL@global:a init 0
grvbR@global:a init 0

instr 3

  kmetro:k init 0.5

  trig:k = metro(kmetro)

  in1:k, in2:k, in3:k, in4:k, in5:k, in6:k, in7:k, in8:k, in9:k init 0 // 9 values from the data set txt file.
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

  dens6:k = in1 * 0.001                                   // sunspot number
  gdur:k = in8 * 0.0005                                   // magnetic field change

  a1:a = grain(p4, p5 + kj5, p6 + dens6 + kj6, p7, p8, p9 + gdur, p10, p11, p12)
  // xamp, xpitch, xdens, kampoff(max amp deviation from xamp), kpitchoff, kgdur, igfn,

  // k1  linenr    iamp*10,.05*idur,.95*idur,.02
  // kenv lineseg
  // a2 vdelay a1*0.5, 1, 100

  outs (a1 * 0.5) * 5.5, (a1 * 0.5) * 5.5

  grvbL = grvbL + a1 * 0.5
  grvbR = grvbR + a1 * 0.5

endin

instr 99

  dur:i = p3
  rvbtim:i = 2.5
  hiatn:i = 0.5
  grvbL = nreverb(grvbL, rvbtim, hiatn)
  grvbR = nreverb(grvbR, rvbtim, hiatn)
  outs grvbL * 5.5, grvbR * 5.5

  grvbL = 0
  grvbR = 0

endin
</CsInstruments>
<CsScore>
i 99 0 -1

// DATA input Example
//              4.amp 5.frq  6.dns 7.amff  8.foff  9.gdrr  10.gfn  11.wfn  12.mgdur

i 3 0  9 0.1 200  5 0 10000 0.005 1 3 1
i 3 10 9 0.1 1200 6 0 8000  0.006 1 3 1
i 3 20 9 0.1 2200 3 0 6000  0.003 1 3 1
i 3 30 9 0.1 200  8 0 1000  0.009 1 3 1

e
</CsScore>
</CsoundSynthesizer>
