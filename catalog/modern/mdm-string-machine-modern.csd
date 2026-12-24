<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-string-machine-modern.csd: String Machine
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// phase signals
gaphs@global:a[] init 12
// lowest oct
oct:i = 4
// partial arrays
iarr:i[] init sr / (2 * cpspch(oct + 1))

// sawtooth table generation
while oct < 12 do
// reset partial table
cnt:i = 0
while cnt < lenarray(iarr) do
iarr[cnt] = 0
cnt += 1
od
// fill partial table
cnt = 1
while cnt <= sr / (2 * cpspch(oct + 1)) do
iarr[cnt-1] = 1 / cnt
cnt += 1
od
// create bandlimited table
ifn:i = ftgen(oct, 0, 16384, 10, iarr)
oct += 1
od

// 12 phase signals
instr 1
  nst:i = p4 / 100
  gaphs[p4] = phasor:a(cpspch(nst))
  if p4 < 11 then
  nst += 0.01
  schedule(1 + nst, 0, p3, p4 + 1)
  endif
endin

schedule(1., 0, -1, 0)

// note generator
gsig@global:a init 0
instr 2
  pch:i = pchmidinn(p4)
  ndx:i = round(frac(pch) * 100)
  oct:i = int(pch)
  itab:i = oct < 4 ? 4 : (oct > 12 ? 12 : oct)
  a1:a = tablei:a(gaphs[ndx] * 2^oct, itab, 1, 0, 1)
  gsig += a1 * linenr:a(p5 / 127 * 0.2, 0, 0.2, 0.01)
endin

// VCA
instr 3
  act:k = active:k(2)
  gate:k = act > 0 ? 1 : 0
  if gate > 0 then
  kht:k = 0.2
  else
  kht = 0.1
  endif
  env:k = portk(gate, kht)
  gsig *= env
endin

schedule(3, 0, -1)

// chorus
instr 4
  mod1:a = randi:a(3, 0.75) + oscili(2, 0.35) + 31
  mod2:a = randi:a(2, 0.65) + oscili(3, 0.55) + 29
  a1:a = vdelay(gsig * 0.5, mod1, 35)
  a2:a = vdelay(gsig * 0.5, mod2, 35)
  outs ((gsig + a1)) * 3.2, ((gsig + a2)) * 3.2
  gsig = 0
endin

schedule(4, 0, -1)
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
