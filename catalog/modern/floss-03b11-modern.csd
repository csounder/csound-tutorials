<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03b11-modern.csd: Instruments That Talk by Name
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

instr 1   // send i-values
  chnset 1, "sio"
  chnset -1, "non"
endin

instr 2   // send k-values
  freq:k = randomi:k(100, 300, 1)
  chnset freq, "cntrfreq"
  kbw:k = freq / 10
  chnset kbw, "bandw"
endin

instr 3   // send a-values
  nois:a = rand:a(0.1)
  chnset nois, "noise"
loop:
  dur:i = random:i(0.3, 1.5)
  timout 0, dur, again
  reinit loop
again:
  freq:i = random:i(400, 1200)
  amp:i = random:i(0.1, 0.3)
  sig:a = oscils(amp, freq, 0)
  env:a = transeg:a(1, dur, -10, 0)
  sine:a = sig * env
  chnset sine, "sine"
endin

instr 11  // receive some chn values and send again
  val1:i = chnget:i("sio")
  val2:i = chnget:i("non")
  cntfreq:k = chnget:k("cntrfreq")
  bandw:k = chnget:k("bandw")
  anoise:a = chnget:a("noise")
  filt:a = reson(anoise, cntfreq, bandw)
  filt = balance(filt, anoise)
  chnset filt, "filtered"
endin

instr 12  // mix the two audio signals
  mix1:a = chnget:a("sine")
  mix2:a = chnget:a("filtered")
  chnmix mix1, "mix"
  chnmix mix2, "mix"
endin

instr 20  // receive and reverb
  mix:a = chnget:a("mix")
  aL:a, aR:a freeverb mix, mix, 0.8, 0.5
  outs aL * 3.9, aR * 3.9
endin

instr 100 // clear
  chnclear "mix"
endin
</CsInstruments>
<CsScore>
i 1   0 20
i 2   0 20
i 3   0 20
i 11  0 20
i 12  0 20
i 20  0 20
i 100 0 20
</CsScore>
</CsoundSynthesizer>
