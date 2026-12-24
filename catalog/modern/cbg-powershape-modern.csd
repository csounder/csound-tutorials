<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-powershape-modern.csd: Powershape: Bending a Voice
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by the host

gsine@global:i = ftgen(0, 0, 4096, 10, 1)     // ,0,1/2,0,1/4,0,1/8,0,1/16,0,1/32,0,1/64
i_:i = ftgen(1000, 0, 256, 10, 1)

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)       // portamento time ramps up from zero
  gshape@global:k = 1                         // amount, 0.1 to 100
  gshape = portk(gshape, porttime)
  glevel@global:k = 0.5                       // level, 0 to 50
  glevel = portk(glevel, porttime)
  glevel = portk(glevel, porttime)
  gTestTone@global:k init 0                   // TestTone
  if gTestTone == 1 then                      // if test tone selected...
  oct:k = rspline:k(4, 8, 0.2, 0.5)
  sigL:a = poscil:a(1, cpsoct(oct), gsine)    // ...generate a tone
  sigR:a = sigL                               // right channel equal to left channel
  else                                        // otherwise...
  sigL = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  sigR = sigL
  endif
  fullscale:i = 0dbfs                         // define fullscale amplitude value
  aL:a = powershape(sigL, gshape, fullscale)  // create powershaped signal
  aR:a = powershape(sigR, gshape, fullscale)  // create powershaped signal
  level:a = interp(glevel)
  outs aL * level, aR * level

  // display transfer function
  if changed:k(gshape) == 1 then
  reinit REBUILD_TF
  endif
REBUILD_TF:
  Ptr:k init 0
  while Ptr < ftlen(1000) do
  kVal:k init -1
  aVal:a = powershape(a(kVal), gshape, fullscale) // create powershaped signal
  tablew k(aVal), Ptr, 1000
  Ptr += 1
  kVal += 2 / ftlen(1000)
  od

  rireturn
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
