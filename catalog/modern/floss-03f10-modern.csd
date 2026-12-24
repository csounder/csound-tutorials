<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03f10-modern.csd: An Opcode That Makes Things Dirty
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 256, 10, 1) // sine wave
seed 0                              // each time different seed

opcode TabDirtk(ift:i, trig:k, perc:k):void
  // "dirties" a function table by applying random deviations at a k-rate trigger
  // input: function table, trigger (1 = perform manipulation), deviation as percentage
  if trig == 1 then                 // just work if you get a trigger signal
  ndx:k = 0
loop:
  krand:k = random:k(-perc / 100, perc / 100)
  val:k = tab:k(ndx, ift)           // read old value
  newval:k = val + (val * krand)    // calculate new value
  tabw newval, ndx, gSine           // write new value
  loop_lt ndx, 1, ftlen(ift), loop  // loop construction
  endif
endop

instr 1
  Trig:k = metro(1, 0.00001)        // trigger signal once per second
  TabDirtk gSine, Trig, 10
  Sig:a = poscil:a(0.2, 400, gSine)
  outs Sig * 2.9, Sig * 2.9
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
