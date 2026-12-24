<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd5000-modern.csd: Bass Drum, Short Version
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab256@global:i = ftgen(256, 0, 262144, 10, 1)

instr 1
  setksmps 1

  vol:i = 2.7                                  // volume
  bpm:i = 140.00                               // tempo
  rel:i = 0.1667                               // release time
  frq0:i = 5.3333                              // start freq. / note frq.
  frqe:i = 14.000                              // freq. env. speed

  i001:i = 1 / 65536
  vel:i = 0.0039 + p5 * p5 / 16192             // velocity
  btime:i = 60 / bpm                           // beat time
  vol = vel * vol
  cps0:i = 440.0 * exp(log(2.0) * (p4 - 69.0) / 12.0) // note frequency
  p3 = p3 + rel + 0.1

start01:

  cps:k = expseg:k(frq0 - 1, btime / frqe, (frq0 - 1) * 0.5)
  cps = (cps + 1) * cps0
  numh:k = sr / (2 * cps)
  a_:a = buzz(sr / (20 * 3.14159265), cps, numh, 256, 0.25)
  a__:a = buzz(sr / (20 * 3.14159265), cps, numh, 256, 0.75)
  osc0:a = tone(a_ - a__, 20)
  osc1:a = osc0 * 1.0
  oscn:a = unirand:a(2)
  oscn = (oscn - 1) * 1.0

  ffrq:k = port(cps0, btime / 8, cps0 * frq0)  // osc. 1
  osc1 = butterlp(osc1, ffrq)
  ax1:a = osc1

  oscn = butterbp(oscn, 8372, 8372)            // noise
  ffrq = port(65.4, btime / 16, 2093)
  oscn = butterlp(oscn, ffrq)
  axn:a = oscn

  env1l:k = linseg:k(-0.25, 0.00275, -0.25, 0.00001, 1.0, 0.005, 1, 1, 1)
  env1e:k = expseg:k(1, 1, 0.001, 1, 0.001, 1, 0.001, 1, 0.001)
  kenvx:k = expseg:k(1, p3 - (rel + 0.1), 1, rel, 1 / 1024)
  env1:a = interp(env1l * env1e)
  aenvx:a = interp(kenvx * vol)

  ax0:a = ax1 * env1

  ax0 = pareq(ax0, 65.4, 2.25, 1.5, 0)         // output EQ
  ax0 = butterlp(ax0, 4186)

  a0x:a = (ax0 + axn) * aenvx

  outall -0.214 * a0x

endin
</CsInstruments>
<CsScore>
t 0 140.000  // tempo

i 1 0.000 0.4000 31 120
i 1 1.000 0.4000 31 120
i 1 2.000 0.4000 31 120
i 1 3.000 0.4000 31 120

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
