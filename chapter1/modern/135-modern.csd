<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 135-modern.csd - Diskin Echo-Resonator
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 135
  amp:i      = p4
  ringTime:i = p5
  loopTime:i = p6

  env:a   = linen(amp, .01, p3, .01)
  voice:a = diskin:a("hellorcb.aif", 1)
  echo:a  = comb(voice * env, ringTime, loopTime)
  outall(voice * 0.75 + echo)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp    ring  loop     frequency
i 135  0     5    0.3    10    .5       // 1/.5 = 2 Hz
i 135  5     5    0.225  5     .25      // 1/.25 = 4 Hz
i 135  10    5    0.225  5     .125     // 1/.125 = 8 Hz
i 135  15    5    0.15   2     .0625    // 1/.0625 = 16 Hz
i 135  20    5    0.15   2     .03125   // 1/.03125 = 32 Hz
i 135  25    5    0.15   2     .015625  // 1/.015625 = 64 Hz
i 135  30    5    0.03   2     .001     // 1/.001 = 1000 Hz

</CsScore>
</CsoundSynthesizer>
