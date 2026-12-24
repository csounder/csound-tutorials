<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-adsd-modern.csd: An Envelope with a Gate
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode ADSD(imax:i, att:i, dec:i, sus:i, trig:k):k

  time:k init 0
  kv:k init 0
  per:i = 1 / kr

  if (trig == 1) then
  time = time + per
  if time < att then
  kt:k = att
  kv = imax
  else
  kt = dec
  kv = sus
  endif
  else
  kv = 0
  time = 0
  endif

  env:k = portk(kv, kt)
  xout env

endop

instr 1

  trig:k init 1
  kti:k = timeinsts()

  if kti < 2 then
  trig = 1
  elseif kti < 4 then
  trig = 0
  elseif kti < 6 then
  trig = 1
  else
  trig = 0
  endif

  k1:k = ADSD(1, 0.01, 0.1, 0.8, trig)
  a1:a = vco2(k1, 440)

  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 7
</CsScore>
</CsoundSynthesizer>
