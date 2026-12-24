<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c11-modern.csd: A Sine That Wears Out
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 256, 10, 1) // sine wave
seed 0                             // each time different seed

instr 1
  timinstk:k = timeinstk()         // time in control-cycles
  kcount:k init 1
  if timinstk == kcount * kr then  // once per second table values manipulation:
  ndx:k = 0
loop:
  krand:k = random:k(-0.1, 0.1)    // random factor for deviations
  val:k = table:k(ndx, gSine)      // read old value
  newval:k = val + (val * krand)   // calculate new value
  tablew newval, ndx, gSine        // write new value
  loop_lt ndx, 1, 256, loop        // loop construction
  kcount = kcount + 1              // increase counter
  endif
  sig:a = poscil:a(0.2, 400, gSine)
  outs sig * 3.1, sig * 3.1
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
