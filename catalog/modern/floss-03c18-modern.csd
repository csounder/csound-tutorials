<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c18-modern.csd: A Level That Wanders in Decibels
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
seed 0

instr 1
  upper:i = 0                      // upper and ...
  lower:i = -24                    // ... lower limit in dB
  val1:i = random:i(lower, upper)  // starting value
loop:
  durloop:i = random:i(0.5, 2)     // duration of each loop
  timout 0, durloop, play
  reinit loop
play:
  val2:i = random:i(lower, upper)  // final value
  kdb:k = linseg:k(val1, durloop, val2)
  val1 = val2                      // let ival2 be ival1 for next loop
  rireturn                         // end reinit section
  aTone:a = poscil:a(ampdb(kdb), 400, gSine)
  outs aTone * 0.86, aTone * 0.86
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
