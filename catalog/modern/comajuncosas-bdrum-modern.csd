<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-bdrum-modern.csd: Stomper Kick Drum
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

instr 1
  // drum modeler
  // based on stomper ultra++ oscillator module.
  // more about stomper at http://zap.base.org
  // ported to csound by josep m comajuncosas/ AUG98
  // model 1: 2 oscillators : kicks

  p3 = (p3 < 0.3 ? p3 : 0.3) // set p3 to the longer osc envelope time and youll save time

  // settings for OSC1:

  dur1:i = 0.3            // duration
  freqst1:i = 200         // initial frequency
  freqnd1:i = 20          // final frequency
  ampst1:i = 1            // initial amplitude multip.
  ampnd1:i = 0            // final amplitude multip.
  ampenv1:i = 7.5858      // amplitude envelope shaping factor (.01 to 100)
  cpsenv1:i = 0.182       // frequency envelope shaping factor (.01 to 100)
  curveshape1:i = 0.8318  // waveform shaping factor (.01 to 100)

  // settings for OSC2:

  dur2:i = 0.003
  freqst2:i = 6000
  freqnd2:i = 0
  ampst2:i = 1
  ampnd2:i = 0
  ampenv2:i = 7.9433
  cpsenv2:i = 1.9055
  curveshape2:i = 1

  // osc 1

  timout 0, dur1, osc1
  kgoto skip1

  // envelopes

osc1:
  phase1:k = phasor:k(1 / dur1)

  amp1:k = pow:k(phase1, ampenv1)
  amp1 = 1 - amp1
  cps1:k = pow:k(phase1, cpsenv1)
  cps1 = (freqst1 - freqnd1) * (1 - cps1) + freqnd1

  // oscillator

  drum1:k = oscili:k(amp1, cps1, 1)

  // variable waveshaper

  if drum1 < 0 goto neg1
  kshaper1:k = pow:k(drum1, curveshape1)
  goto out1
neg1:
  kshaper1 = pow:k(-drum1, curveshape1)
  kshaper1 = (kshaper1 < 0 ? kshaper1 : -kshaper1)
out1:
  ashaper1:a = upsamp(kshaper1)
  outall ashaper1 * 0.488

  // osc 2
skip1:

  timout 0, dur2, osc2
  kgoto skip2

  // envelopes

osc2:
  phase2:k = phasor:k(1 / dur2)

  amp2:k = pow:k(phase2, ampenv2)
  amp2 = 1 - amp2
  cps2:k = pow:k(phase2, cpsenv2)
  cps2 = (freqst2 - freqnd2) * (1 - cps2) + freqnd2

  // oscillator

  drum2:k = oscili:k(amp2, cps2, 1)

  // variable waveshaper

  if drum2 < 0 goto neg2
  kshaper2:k = pow:k(drum2, curveshape2)
  goto out2
neg2:
  kshaper2 = pow:k(-drum2, curveshape2)
  kshaper2 = (kshaper2 < 0 ? kshaper2 : -kshaper2)
out2:
  ashaper2:a = upsamp(kshaper2)
  outall ashaper2 * 0.488

skip2:
endin
</CsInstruments>
<CsScore>
// f1 0 8193 11 200 1 1
// f1  0 256   7 0 128 1 0 -1 128 0

t 0 170
i 1 0 1
i 1 + .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .5
i 1 . .
i 1 . 1
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .75
i 1 . .25
i 1 . .5
i 1 . .5
e
e
</CsScore>
</CsoundSynthesizer>
