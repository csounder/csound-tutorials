<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03f04-modern.csd: Noise Through Filtered Echoes
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
seed 0

opcode FiltFb(Snd:a, kFb:k, FiltFq:k, kQ:k, MaxDel:i, DelTm:a):(a, a)
  // ;delay and feedback of a band filtered input signal
  // input: aSnd = input sound; kFb = feedback multiplier (0-1); kFiltFq: center frequency for the reson band filter (Hz); kQ = band width of reson filter as kFiltFq/kQ; iMaxDel = maximum delay time in seconds; aDelTm = delay time
  // output: aFilt = filtered and balanced aSnd; aDel = delay and feedback of aFilt
  Del:a init 0
  Filt:a = reson(Snd, FiltFq, FiltFq / kQ)
  Filt = balance(Filt, Snd)
  Del = vdelayx(Filt + kFb * Del, DelTm, MaxDel, 128) // variable delay
  xout Filt, Del
endop

opcode Opus123_FiltFb(Snd:a):a
  // ;the udo FiltFb here in my opus 123 :)
  // input = aSnd
  // output = filtered and delayed aSnd in different mixtures
  kdB:k = randomi:k(-18, -6, 0.4)                   // random movement between -18 and -6
  Snd = Snd * ampdb(kdB)                            // applied as dB to noise
  FiltFq:k = randomi:k(100, 1000, 1)                // random movement between 100 and 1000
  iQ:i = 5
  iFb:i = 0.7                                       // feedback multiplier
  DelTm:a = randomi:a(0.1, 0.8, 0.2)                // random movement between .1 and .8 as delay time
  Filt:a, Del:a FiltFb Snd, iFb, FiltFq, iQ, 1, DelTm
  dbFilt:k = randomi:k(-12, 0, 1)                   // two random movements between -12 and 0 (dB) ...
  dbDel:k = randomi:k(-12, 0, 1)                    // ... for the noise and the delay signal
  aOut:a = Filt * ampdb(dbFilt) + Del * ampdb(dbDel) // mix it
  xout aOut
endop

instr 1                                             // well known context as instrument
  Snd:a = rand:a(0.2)
  kdB:k = randomi:k(-18, -6, 0.4)                   // random movement between -18 and -6
  Snd = Snd * ampdb(kdB)                            // applied as dB to noise
  FiltFq:k = randomi:k(100, 1000, 1)                // random movement between 100 and 1000
  iQ:i = 5
  iFb:i = 0.7                                       // feedback multiplier
  DelTm:a = randomi:a(0.1, 0.8, 0.2)                // random movement between .1 and .8 as delay time
  Filt:a, Del:a FiltFb Snd, iFb, FiltFq, iQ, 1, DelTm
  dbFilt:k = randomi:k(-12, 0, 1)                   // two random movements between -12 and 0 (dB) ...
  dbDel:k = randomi:k(-12, 0, 1)                    // ... for the noise and the delay signal
  aOut:a = Filt * ampdb(dbFilt) + Del * ampdb(dbDel) // mix it
  aOut = linen:a(aOut, 0.1, p3, 3)
  outs aOut * 3.1, aOut * 3.1
endin

instr 2                                             // well known context UDO which embedds another UDO
  Snd:a = rand:a(0.2)
  aOut:a = Opus123_FiltFb(Snd)
  aOut = linen:a(aOut, 0.1, p3, 3)
  outs aOut * 3.1, aOut * 3.1
endin

instr 3                                             // other context: two delay lines with buzz
  Freq:k = randomh:k(200, 400, 0.08)                // frequency for buzzer
  Snd:a = buzz(0.2, Freq, 100, gSine)               // buzzer as aSnd
  FiltFq:k = randomi:k(100, 1000, 0.2)              // center frequency
  DelTm1:a = randomi:a(0.1, 0.8, 0.2)               // time for first delay line
  DelTm2:a = randomi:a(0.1, 0.8, 0.2)               // time for second delay line
  Fb1:k = randomi:k(0.8, 1, 0.1)                    // feedback for first delay line
  Fb2:k = randomi:k(0.8, 1, 0.1)                    // feedback for second delay line
  a0:a, Del1:a FiltFb Snd, Fb1, FiltFq, 1, 1, DelTm1 // delay signal 1
  a0, Del2:a FiltFb Snd, Fb2, FiltFq, 1, 1, DelTm2  // delay signal 2
  Del1 = linen:a(Del1, 0.1, p3, 3)
  Del2 = linen:a(Del2, 0.1, p3, 3)
  outs Del1 * 3.1, Del2 * 3.1
endin
</CsInstruments>
<CsScore>
i 1 0  30
i 2 31 30
i 3 62 40
</CsScore>
</CsoundSynthesizer>
