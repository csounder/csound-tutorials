<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-bp-distortion-modern.csd: Bohlen-Pierce: Distortion and Reverb
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gRevL@global:a init 0
gRevR@global:a init 0

gDis@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

turnon 19
turnon 20
instr 1999             // the end
  event_i "e", 0, 12
endin

instr pierce

  vol:k init 0.787402  // controller 1, 0 to 1
  // kvol  port  kvol, .1

  dis:k init 0.944882  // controller 21, 0 to 1

  cut:k init 2.51181   // controller 22, 1 to 4
  // kcut  port  kcut, .06

  kpan:k init 0.503937 // controller 23, 0 to 1
  // kpan  port  kpan, .1

  jit:k init 1.5748    // controller 24, 0 to 5
  // kjit   port  kjit, .1

  ndx:k init 6.31496   // controller 25, 1 to 16
  // kndx  port  kndx, .1

  rvb:k init 0.708661  // controller 26, 0 to 1

  atk:k init 0.001     // controller 27, .001 to 1
  rel:k init 0.853543  // controller 28, .1 to 3

  amp:i = 0.5 * p5 / 127
  frq:i = cpstuni(p4, gpierce)

  gate:k = madsr:k(i(atk), 0.2, 0.8, i(rel))

  jit1:k = jitter(jit, 0.2, 22)
  jit2:k = jitter(jit, 0.3, 33)

  sig1:a = foscil(amp * gate, frq + jit1, 1, 2, ndx + 2, 1)
  sig2:a = foscil(amp * gate, frq + jit2, 1, 2, ndx + 4, 1)
  sig3:a = foscil(amp * gate, frq, 1, 1, ndx + 3, 1)

  sig:a = (sig1 + sig2 + sig3) * vol

  sig = butlp(sig, frq * cut * gate)

  Left:a, Right:a pan2 sig, kpan

  outs Left * 0.63, Right * 0.63

  gDis = gDis + sig * dis

  gRevL = gRevL + Left * rvb
  gRevR = gRevR + Right * rvb

endin

instr 19
  pre:k init 2
  post:k init 0.125
  shap1:k init 0.14
  shap2:k init -0.27
  ar:a = distort1(gDis, pre, post, shap1, shap2, 1)
  ar = clip(ar, 0, 0.5)
  outs ar * 0.63, ar * 0.63
  clear gDis
endin

instr 20
  denorm gRevL, gRevR
  aL:a, aR:a reverbsc gRevL, gRevR, 0.850, 12000, sr, 0.5, 1
  outs aL * 0.63, aR * 0.63
  clear gRevL, gRevR
endin
</CsInstruments>
<CsScore>
i 1999 0 12  // stops after 12 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "pierce" 0   0.66 48 100
i "pierce" 0.6 0.66 55 80
i "pierce" 1.2 0.66 60 90
i "pierce" 1.8 0.66 63 85
i "pierce" 2.4 0.66 67 95
i "pierce" 3   0.66 72 110
i "pierce" 3.6 0.66 70 90
i "pierce" 4.2 1.32 67 80
i "pierce" 5.4 3    48 85
i "pierce" 5.4 3    60 85
i "pierce" 5.4 3    63 85
i "pierce" 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
