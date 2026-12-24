<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a05-modern.csd: Ask for Ten Partials
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Joachim Heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1            // master instrument
  numparts:i = p4  // number of partials
  basfreq:i = 200  // base frequency
  part:i = 1       // count variable for loop
  // loop for inumparts over the ipart variable
  // and trigger inumpartss instanes of the subinstrument
loop:
  freq:i = basfreq * part
  amp:i = 1 / part / numparts
  event_i "i", 10, 0, p3, freq, amp
  loop_le part, 1, numparts, loop
endin

instr 10           // subinstrument for playing one partial
  freq:i = p4      // frequency of this partial
  amp:i = p5       // amplitude of this partial
  env:a = transeg:a(0, 0.01, 0, amp, p3 - 0.1, -10, 0)
  part:a = poscil:a(env, freq, gSine)
  outs part, part
endin
</CsInstruments>
<CsScore>
//  number of partials
i 1 0      3  10
i 1 3      3  20
i 1 6      3  2
</CsScore>
</CsoundSynthesizer>
