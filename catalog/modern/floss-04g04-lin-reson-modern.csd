<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g04-lin-reson-modern.csd: A Resonator from Newton
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode lin_reson(ain:a, kf:k, damp:k):a
  setksmps 1
  vel:a init 0  // velocity
  ax:a init 0   // deflection x
  kc:k = 2 - sqrt(4 - damp^2) * cos(kf * 2 * 3.1415927 / sr)
  acel:a = -kc * ax
  vel = vel + acel + ain
  vel = vel * (1 - damp)
  ax = ax + vel
  xout ax
endop

instr 1
  exc:a = rand:a(p4)
  aout:a = lin_reson(exc, p5, p6)
  outall aout * 5.6
endin
</CsInstruments>
<CsScore>
//    p4   p5  p6
//    excitaion  freq  damping
i 1 0 5 .0001 440 .0001
</CsScore>
</CsoundSynthesizer>
