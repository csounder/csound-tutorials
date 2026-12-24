<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g05-nonlin-reson-modern.csd: A Crooked Spring
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, -1, 510, .15, 4, -.15, 510, 1)
Tab3@global:i = ftgen(3, 0, 1024, 7, -1, 350, .1, 100, -.3, 100, .2, 100, -.1, 354, 1)

// simple damped nonlinear resonator
opcode nonlin_reson(ain:a, kc:k, damp:k, ifn:i):a
  setksmps 1
  vel:a init 0                         // velocity
  def:a init 0                         // deflection
  acel:a = tablei:a(def, ifn, 1, 0.5)  // acceleration = -c1*f1(def)
  acel = -kc * acel
  vel = vel + acel + ain               // vel += acel + excitation
  vel = vel * (1 - damp)
  def = def + vel
  xout def
endop

instr 1
  env:k = oscil:k(p4, 0.5, 1)
  exc:a = rand:a(env)
  aout:a = nonlin_reson(exc, p5, p6, p7)
  outall aout * 3.1
endin
</CsInstruments>
<CsScore>
//    p4   p5  p6  p7
//      excitation   c1     damping ifn
i 1 0 20 .0001 .01 .00001 3
// i1 0 20   .0001       .01    .00001   2
</CsScore>
</CsoundSynthesizer>
