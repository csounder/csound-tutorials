<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-random-gate-modern.csd: A Voice with Holes
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
gOff@global:i = 0                   // value to offset soundfile

instr trig
  // random durations will be divided in half in instr 1
  // if KDur = 1 second, sfile plays for .5 seconds
  // then there is silence for .5 seconds
  Dur:k init 2
  kTrig:k = metro(1 / Dur)
  kMin:k = 0.125                    // min. duration in seconds
  kMax:k = 1                        // Maximum duration
  Dur = trandom(kTrig, kMin, kMax)  // create random dur each time metro triggers
  schedkwhen kTrig, 0, 2, 1, 0, Dur
endin

instr 1
  Dur:i = p3 / 2                    // divide random durations in half
  Amp:i = 0.8
  Env:a = linseg:a(0, 0.003, Amp, Dur - 0.007, Amp, 0.003, 0)
  Sig:a = diskin:a("sp_adrien.aif", 1, gOff, 1)
  outs Sig * Env, Sig * Env
  gOff += Dur
endin
</CsInstruments>
<CsScore>
i "trig" 0 16
</CsScore>
</CsoundSynthesizer>
