<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-five-distributions-modern.csd: Melody with a Chosen Deviation
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 256, 10, 1)   // sine wave

opcode TabDirtk(ift:i, trig:k, perc:k):void
  // "dirties" a function table by applying random deviations at a k-rate trigger
  // input: function table, trigger (1 = perform manipulation),
  // deviation as percentage
  if trig == 1 then                        // just work if you get a trigger signal
  ndx:k = 0
  while ndx < ftlen(ift) do
  val:k = table:k(ndx, ift)                // read old value
  newval:k = val + rnd31:k(perc / 100, 0)  // calculate new value
  tablew newval, ndx, gSine                // write new value
  ndx += 1
  od
  endif
endop

instr 1
  Trig:k = metro(1)                        // trigger signal once per second
  Perc:k = linseg:k(0, p3, 100)
  TabDirtk gSine, Trig, Perc
  Sig:a = poscil:a(0.2, 400, gSine)
  outs Sig, Sig
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
