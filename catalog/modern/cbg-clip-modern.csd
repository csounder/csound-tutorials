<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-clip-modern.csd: Three Ways to Clip
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by the host

i_:i = ftgen(1000, 0, 256, 10, 1)

// Author: Iain McCurdy (2012)

instr 1
  InGain:k init 1                        // Input gain, 1 to 10
  GainComp:k init 0                      // Gain compressor
  klimit:k init 1                        // Limit, 0.001 to 1
  method:k init 1                        // Method, 1 to 3: B.D.J. | Sine | Tanh

  karg:k init 0.5                        // Argument, 0 to 1
  level:k init 0.7                       // Level, 0 to 10
  aIn:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigL:a = aIn * InGain
  sigR:a = aIn * InGain

  // clip meter
  rmsL:k = rms:k(sigL, 10) * 3
  rmsR:k = rms:k(sigR, 10) * 3
  if (trigger:k(rmsL, klimit, 0) == 1 || trigger:k(rmsR, klimit, 0) == 1) then

  elseif (trigger:k(rmsL, klimit, 1) == 1 || trigger:k(rmsR, klimit, 1) == 1) then

  endif

  if changed(klimit, method, karg) == 1 then // if a variable change indicator is received...
  reinit UPDATE                          // ...begin a reinitialisation pass from label 'start'
  endif                                  // end of conditional branching
UPDATE:                                  // label
  sigL = clip(sigL, i(method) - 1, i(klimit), i(karg))
  sigR = clip(sigR, i(method) - 1, i(klimit), i(karg))

  // display transfer function
  Ptr:k init 0
  while Ptr < ftlen(1000) do
  kVal:k init -1
  aVal:a = clip(a(kVal), i(method) - 1, i(klimit), i(karg))
  tablew k(aVal), Ptr, 1000
  Ptr += 1
  kVal += 2 / ftlen(1000)
  od

  rireturn                               // return to performance passes from initialisation pass
  if (GainComp == 1) then
  sigL = sigL * (1 / sqrt(klimit))
  sigR = sigR * (1 / sqrt(klimit))
  endif
  outs sigL * level, sigR * level
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
