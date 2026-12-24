<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-depletion-modern.csd: Each Value Once
// Grant Chu Covell. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab21@global:i = ftgen(21, 0, 17, -2, 400, 410, 420, 430, 440, 450, 460, 470, 480, 490)

// ; depletion.orc
// ; grant chu covell
// ; 15 march 1999

instr 1
  // ; inits
  dur:i = p3
  iseed:i = p4
  seed iseed
  origtbllen:i = 10
  ftable:i = 21
  tablelen:i = origtbllen
  index:i = 0

core:

  // ; select value
  index = unirand:i((tablelen))
  index = int(index)
  element:i = table:i(index, ftable)

  // ; deplete value from table
  oldindex:i = index
loop:
  val:i = table:i(oldindex + 1, ftable)
  tablew val, oldindex, ftable
  oldindex = oldindex + 1

  if oldindex < tablelen goto loop
  tablelen = tablelen - 1

  // ; for testing
  // ; iidxval1    =              0
  // ; testtable:
  // ;   ival1     table          iidxval1, iftable
  // ;             print          iidxval1, ival1, iindex
  // ;   iidxval1  =              iidxval1 + 1
  // ;   if iidxval1 < itablelen  goto testtable

  // ; the timout loop
  timout 0, dur / origtbllen, again

  reinit core

again:
  shape:k = linen:k(1, 0.1, dur / origtbllen, 0.1)
  a1:a = oscili:a(0.854, element, 1)
  outall a1 * shape

  rireturn

endin
</CsInstruments>
<CsScore>
// DEPLETION.SCO
// GRANT CHU COVELL
// 15 MARCH 1999

i 1 0 20 2
</CsScore>
</CsoundSynthesizer>
