<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-band-limited-pwm-modern.csd: Clean Pulse Width Modulation
// Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)

instr 1                             // band limited PWM
  setksmps 1
  // coded by Josep M Comajuncosas / janÂ«98-dec'02
  ic:i = 0.9992
  ik:i = (1 + ic) / 2

  amp:i = 0.946                     // intended max. amplitude
  env:k = linen:k(1, 0.2, p3, 0.2)  // volume envelope
  freq:k = cpspch(p4)
  bound:i = sr / 4                  // set it to sr/2 for true BL square wave
  ratio:k = line:k(0.01, p3, 0.99)
  pulse1:a = buzz(1, freq, bound / freq, 1)
  temp:a delayr 1 / 20
  pulse2:a = deltapi(ratio / freq)
  delayw pulse1
  vpw:a = pulse1 - pulse2
  leaky:a = biquad(vpw, 1, 0, 0, 1, -ic, 0)
  pwmdc:a = biquad(leaky, ik, -ik, 0, 1, -ic, 0)
  pwm:a = pwmdc + ratio - 0.5
  outall 0.5 * pwm * amp * env
endin
</CsInstruments>
<CsScore>
i 1 0 2 6.00
i 1 2 2 7.00
i 1 4 2 8.00
i 1 6 2 9.00
i 1 8 2 10.00

i 1 10 30 7.00
e
</CsScore>
</CsoundSynthesizer>
