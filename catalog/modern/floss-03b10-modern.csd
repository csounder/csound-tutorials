<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03b10-modern.csd: Three Players on One Bus
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .5, .3, .1)

// example by joachim heintz

// initialize the global audio variables
gBusL@global:a init 0
gBusR@global:a init 0
// make the seed for random values each time different
seed 0

instr 1                       // produces short signals
loop:
  Dur:i = random:i(0.3, 1.5)
  timout 0, Dur, makenote
  reinit loop
makenote:
  Freq:i = random:i(300, 1000)
  Vol:i = random:i(-12, -3)   // dB
  iPan:i = random:i(0, 1)     // random panning for each signal
  aSin:a = oscil3:a(ampdb(Vol), Freq, 1)
  Env:a = transeg:a(1, Dur, -10, 0) // env in a-rate is cleaner
  Add:a = aSin * Env
  aL:a, aR:a pan2 Add, iPan
  gBusL = gBusL + aL          // add to the global audio signals
  gBusR = gBusR + aR
endin

instr 2                       // produces short filtered noise signals (4 partials)
loop:
  Dur:i = random:i(0.1, 0.7)
  timout 0, Dur, makenote
  reinit loop
makenote:
  Freq:i = random:i(100, 500)
  Vol:i = random:i(-24, -12)  // dB
  iPan:i = random:i(0, 1)
  Nois:a = rand:a(ampdb(Vol))
  Filt:a = reson(Nois, Freq, Freq / 10)
  Res:a = balance(Filt, Nois)
  Env:a = transeg:a(1, Dur, -10, 0)
  Add:a = Res * Env
  aL:a, aR:a pan2 Add, iPan
  gBusL = gBusL + aL          // add to the global audio signals
  gBusR = gBusR + aR
endin

instr 3                       // reverb of gaBus and output
  aL:a, aR:a freeverb gBusL, gBusR, 0.8, 0.5
  outs aL * 2, aR * 2
endin

instr 100                     // clear global audios at the end
  clear gBusL, gBusR
endin
</CsInstruments>
<CsScore>
i 1   0 20
i 2   0 20
i 3   0 20
i 100 0 20
</CsScore>
</CsoundSynthesizer>
