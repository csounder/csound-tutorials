<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-gerzon-modern.csd: Stereo from Mono: Gerzon
// Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
gflag@global:k init 0

opcode AllPass(ain:a):a
  // Generate stable poles
  rad:i = exprand:i(0.1)
  rad = 0.99 - rad
  rad = limit:i(rad, 0, 0.99)
  // iang random -3.1415927, 3.1415927
  ang:i = random:i(-3.1415927, 3.1415927)
  ireal:i = rad * cos(ang)
  iimag:i = rad * sin(ang)

  // Generate coefficients from poles
  ia2:i = (ireal * ireal) + (iimag * iimag)
  ia1:i = -2 * ireal
  ia0:i = 1

  ib0:i = ia2
  ib1:i = ia1
  ib2:i = ia0

  aout:a = biquad(ain, ib0, ib1, ib2, ia0, ia1, ia2)

  xout aout
endop

opcode Gerzon(ain:a, width:k, kmode:k):(a, a)
  a1:a = AllPass(ain)
  a2:a = AllPass(a1)

  if kmode > 0 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif
  if kmode > 1 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif
  if kmode > 2 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif
  if kmode > 3 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif
  if kmode > 4 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif
  if kmode > 5 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif
  if kmode > 6 then
  a1 = AllPass(a1)
  a2 = AllPass(a1)
  endif

  out1:a = ain * width + a1
  out2:a = -a2 * width + a1

  xout out1, out2
endop

instr 1                                 // Inputs and control
  ginput@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  gon_gerzon@global:k init 1            // Gerzon method: On gerzon, 0 to 1
  gwidth_gerzon@global:k init 0.384892  // Gerzon method: Enable, 0 to 1
  glevel_gerzon@global:k init 0.53      // Gerzon method: Level, 0 to 1
  gmode_gerzon@global:k init 6          // Second filter mode, 0 to 6: 2-pole | 4-pole | 6-pole | 8-pole | 10-pole | 12-pole | 14-pole
endin

instr 2                                 // flag filter coefficients reinit
  gflag = 1
  turnoff
endin

instr 14                                // Gerzon method
start:
  if gon_gerzon == 1 then
  out1:a, out2:a Gerzon ginput * glevel_gerzon, gwidth_gerzon, gmode_gerzon
  else
  out1 = ginput * glevel_gerzon
  out2 = ginput * glevel_gerzon
  endif

  rireturn
  if gflag == 1 then
  gflag = 0
  reinit start
  endif

  outs out1, out2
endin
</CsInstruments>
<CsScore>
i 1  0 30
i 14 0 30
i 2  0 1
</CsScore>
</CsoundSynthesizer>
