<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-waveset-modern.csd: Waveset: Repeating Single Cycles
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// Author: Iain McCurdy (2012)

instr 1
  rep:k init 1                                            // Repeats, 1 to 100
  mult:k init 1                                           // Mult, 1 to 100
  level:k init 0.7                                        // Level, 0 to 1
  reset:k init 0                                          // Reset
  thresh:k init 1                                         // Threshold, 0 to 1
  rate:k init 0                                           // Rate, 0 to 5
  ktrigger:k = trigger(reset, 0.5, 0)
  kmetro:k = metro(rate, 0.99)
  freeze:k init 0                                         // Freeze
  // asigL, asigR    diskin2    "Songpan.wav",1,0,1            ;USE SOUND FILE FOR TESTING
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)                  // the live input
  sigR:a = sigL
  krms:k = rms((sigL + sigR) * 0.5)
  DynTrig:k = trigger(krms, thresh, 0)

  if (ktrigger + kmetro + DynTrig) > 0 then
  reinit UPDATE
  endif
UPDATE:
  aL:a = waveset(sigL, (rep * mult) + (freeze * 1000000000), 5 * 60 * sr) // PASS THE AUDIO SIGNAL THROUGH waveset OPCODE. Input duration is defined in samples - in this example the expression given equats to a 5 minute buffer
  aR:a = waveset(sigR, (rep * mult) + (freeze * 1000000000), 5 * 60 * sr) // PASS THE AUDIO SIGNAL THROUGH waveset OPCODE. Input duration is defined in samples - in this example the expression given equats to a 5 minute buffer
  rireturn
  outs aL * level, aR * level                             // waveset output are sent to the speakers
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
