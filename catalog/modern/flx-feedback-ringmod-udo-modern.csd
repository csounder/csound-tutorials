<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-feedback-ringmod-udo-modern.csd: Filtered Feedback Delay as an Opcode
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
seed 0

opcode FiltFb(Snd:a):a
  Del:a init 0                             // initialize delay signal
  iFb:i = 0.7                              // feedback multiplier
  kdB:k = randomi:k(-18, -6, 0.4)          // random movement between -18 and -6
  Snd = Snd * ampdb(kdB)                   // applied as dB to noise
  FiltFq:k = randomi:k(100, 1000, 1)       // random movement between 100 and 1000
  Filt:a = reson(Snd, FiltFq, FiltFq / 5)  // applied as filter center frequency
  Filt = balance(Filt, Snd)                // bring aFilt to the volume of aSnd
  DelTm:a = randomi:a(0.1, 0.8, 0.2)       // random movement between .1 and .8 as delay time
  Del = vdelayx(Filt + iFb * Del, DelTm, 1, 128) // variable delay
  dbFilt:k = randomi:k(-12, 0, 1)          // two random movements between -12 and 0 (dB) ...
  dbDel:k = randomi:k(-12, 0, 1)           // ... for the filtered and the delayed signal
  aOut:a = Filt * ampdb(dbFilt) + Del * ampdb(dbDel) // mix it
  xout aOut
endop

instr 1                                    // white noise input
  Snd:a = rand:a(0.2)
  aOut:a = FiltFb(Snd)
  outs aOut * 3, aOut * 3
endin

instr 2                                    // live audio input
  Snd:a = diskin2:a("fox.wav", 1, 0, 1)    // the live input
  aOut:a = FiltFb(Snd)
  outs aOut * 3, aOut * 3
endin
</CsInstruments>
<CsScore>
i 1 0 45  // change to i 2 for live audio input
</CsScore>
</CsoundSynthesizer>
