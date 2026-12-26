<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-eightbitglitchbox-modern.csd: Eight Bit Glitch Box
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// ; pattern discovered by viznut

instr 1
  setksmps 1

  kt:k init 0
  val:k init 0
  phase:k init 1

  param1:k init 7    // Param 1, 0 to 255
  param2:k init 2    // Param 2, 0 to 255
  param3:k init 23   // Param 3, 0 to 255
  param4:k init 9    // Param 4, 0 to 255
  Selector:k init 1  // Selector, 1 to 9

  // kval = (kt*((kt>>7|kt>>2)&23&kt>>9)) & 255

  if phase >= 1 then
  phase = phase - 1
  if (Selector == 1) then
  val = (kt * ((kt >> param1|kt >> param2)&param3&kt >> param4))&255
  elseif (Selector == 2) then
  val = kt * ((kt >> param1|kt >> param2)&param3&kt >> param4)&255
  elseif (Selector == 3) then
  val = kt * (kt >> param1&kt >> param2&param3&kt >> param4)&255
  elseif (Selector == 4) then
  val = kt * (kt >> ((kt >> param1|kt >> param2))&param3&kt >> param4)&255
  elseif (Selector == 5) then
  val = (kt >> param1|kt|kt >> (kt >> param2)) * param3 + ((kt >> param4)&7)&255
  elseif (Selector == 6) then
  val = (val >> param1) + (val >> param2) + kt * (((kt >> param3)|(kt >> param4))&(69&(kt >> 9)))&255
  elseif (Selector == 7) then
  val = kt * (kt >> ((kt >> param1|kt >> param2))&param3&kt >> param4)&255
  elseif (Selector == 8) then
  val = kt * param1&(kt >> param2)|kt * param3&(kt * param4 >> 10)&255
  elseif (Selector == 9) then
  val = (kt >> param1|kt|kt >> param2) * 10 + 4 * (kt&kt >> param3|kt >> param4)&255
  endif

  kt = kt + 1
  endif
  phase = phase + 7350 / sr
  src:a = (val << 7) / 32768
  flt:a = butlp(src, 3500)
  aout:a = dcblock(flt)

  outs aout * 0.7, aout * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
