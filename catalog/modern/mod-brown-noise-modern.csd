<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-brown-noise-modern.csd: Brown Noise, Sample by Sample
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode brown_noise():a

  val:k init random:i(-1, 1)
  aout:a init 0
  sig:a = random:a(-0.1, 0.1)
  ndx:k = 0

  until (ndx >= ksmps) do
  val = mirror((val + sig[ndx]), -1.0, 1.0)
  aout[ndx] = val
  ndx += 1
  od

  xout aout

endop

instr 1
  sig:a = brown_noise()
  sig *= 0.5
  outc sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
