<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1907-modern.csd: Pulse Width and Ramp as Control Signals
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 65537, 10, 1)  // sine wave

instr 1                                                   // pwm and saw-to-ramp modulation for control signals
  iamp:i = 0.35
  lfoamp:i = 0.15
  iamp = iamp - lfoamp
  // pitch and wave shape control
  lfofreq:k = linseg:k(3, 0.7 * p3, 10, 0.3 * p3, 5)
  kratio:k = line:k(0.01, p3, 0.99)
cycle:
  frq:i = i(lfofreq)
  dur:i = (frq > 0 ? 1 / frq : 1 / 3)
  iratio:i = i(kratio)
  rise:i = dur * iratio
  timout 0, dur, shape
  reinit cycle
shape:
  if p4 == 1 goto s2t                                     // ramp/saw mod.
  if p4 == 2 goto vwp                                     // pulse width mod.
s2t:
  kshape:k = linseg:k(-1, rise, 1, dur - rise, -1)        // saw or triangle
  goto contin
vwp:
  kshape = linseg:k(1, rise, 1, 1 / sr, -1, dur - rise, -1) // variable width pulse
  goto contin
contin:
  rireturn
  kamp:k = linen:k(iamp, 0.1, p3, 0.2)                    // amplitude envelope
  sig:a = oscili:a(kamp + kshape * lfoamp, 110, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
// RAMP TO SAWTOOTH
//ins  strt  dur  type
i 1    0     9    1

// PULSE WIDTH
//ins  strt  dur  type
i 1    9.5   9    2
</CsScore>
</CsoundSynthesizer>
