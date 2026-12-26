<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-orban-modern.csd: Stereo from Mono: Orban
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

opcode Orban(ain:a, width:k, kmode:k):(a, a)
  // ; Cascade two filters to create a 4-pole all-pass
  a1:a = AllPass(ain)
  a1 = AllPass(a1)

  a2:a = AllPass(ain)
  if kmode == 1 then
  a2 = AllPass(a2)
  endif

  out1:a = a1 * width + a2
  out2:a = -a1 * width + a2

  xout out1, out2
endop

instr 1                             // Inputs and control
  ginput@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  gon_orban@global:k init 0         // on_orban, 0 to 1
  gwidth_orban@global:k init 0.432  // width_orban, 0 to 1
  glevel_orban@global:k init 1      // level_orban, 0 to 1
  gmode_orban@global:k init 0       // mode_orban, 0 to 1: 2-pole | 4-pole
endin

instr 2                             // flag filter coefficients reinit
  gflag = 1
  turnoff
endin

instr 13                            // Orban method
start:
  if gon_orban == 1 then
  out1:a, out2:a Orban ginput * glevel_orban, gwidth_orban, gmode_orban
  else
  out1 = ginput * glevel_orban
  out2 = ginput * glevel_orban
  endif

  rireturn
  if gflag == 1 then
  gflag = 0
  reinit start
  endif

  outs out1 * 0.85, out2 * 0.85
endin
</CsInstruments>
<CsScore>
i 1  0 30
i 13 0 30
i 2  0 1
</CsScore>
</CsoundSynthesizer>
