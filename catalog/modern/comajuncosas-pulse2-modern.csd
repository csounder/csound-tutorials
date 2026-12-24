<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pulse2-modern.csd: Pulse Width from Two Sawtooths
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 7, 1, 2048, 0)  // Sawtooth
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 1500, 0, 0, 1, 2596, 1)  // 'Comparator function'
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)  // Sine for lfo

// pulse 2

instr 1                             // pwm RU94
  // p4      =         Pitch p5 = PulseWidth in % p6 = PWMmodDepth +/- p6%
  // p7      =         pwmlfoFreq               ;;p8 = LFOwaveForm F#

  pwm:a = oscil:a(p6 * 10, p7, p8)  // =lfo
  saw:a = oscil:a(1000, p4, 1)      // f#1 must be saw
  sqr:a = table:a(saw + (p5 * 10) + 500 + pwm, 2, 0, 0, 1)
  // f#2 = 0-1500:0, 1500-2048:+1

  outall sqr * 0.854                // output scaling
endin
</CsInstruments>
<CsScore>
// test Score,

//i st  dur Hz PW PWM lfoFrq lfoWave
i 1 0.0 2   55 50 48  .5     3
i 1 2.0 2   55 25 23  3      3
i 1 4.0 2   55 2  5   2      3
i 1 6.0 2   55 1  2   1      3
e  // end of score
</CsScore>
</CsoundSynthesizer>
