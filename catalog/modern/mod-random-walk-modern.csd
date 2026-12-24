<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-random-walk-modern.csd: Random Walk
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode random_walk(freq:k, low:i, high:i, steplow:k, stephigh:k):k
  trig:k = metro(freq)
  val:k init random:i(low, high)              // gives us low and high freq range
  if trig=1 then
  sig:k = random:k(steplow, stephigh)         // step size
  val = (val + sig)
  val = mirror((val), low, high)
  endif
  xout val
endop

instr 1
  ksig:k = random_walk(8, 200, 400, -50, 50)  // rate, lofrq,highfrq, lostep,histep
  printks2("random=%f\n", ksig)
  asig:a = oscil(0.2, ksig)
  outall (asig)
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
