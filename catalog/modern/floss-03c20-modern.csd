<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03c20-modern.csd: A Clock That Changes Its Mind
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
seed 0

instr 1
  freq:k init 1                        // give a start value for the trigger frequency
  Trig:k = metro(freq)
  if Trig == 1 then                    // if trigger impulse:
  dur:k = random:k(1, 5)               // random duration for instr 2
  event "i", 2, 0, dur                 // call instr 2
  freq = random:k(0.5, 2)              // set new value for trigger frequency
  endif
endin

instr 2
  freq1:i = random:i(600, 1000)        // starting frequency
  idiff:i = random:i(100, 300)         // difference to final frequency
  freq2:i = freq1 - idiff              // final frequency
  Freq:k = expseg:k(freq1, p3, freq2)  // glissando
  Maxdb:i = random:i(-12, 0)           // peak randomly between -12 and 0 dB
  Amp:k = transeg:k(ampdb(Maxdb), p3, -10, 0) // envelope
  aTone:a = poscil:a(Amp, Freq, gSine)
  outs aTone * 0.78, aTone * 0.78
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
