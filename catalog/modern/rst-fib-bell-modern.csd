<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-bell-modern.csd: Fibonacci Bell
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci Bell
// made for this library by Dr.B & Dr.C, December 2026
// Its partials are the Fibonacci numbers 1, 2, 3, 5, 8, 13, 21 and 34. One knob moves them
// to the powers of the golden number, 1, 1.618, 2.618 and so on. The two are nearly the same row.

gaL@global:a init 0
gaR@global:a init 0

opcode Partials(cps:k, kgold:k, bri:k, dec:k, ia:i, ib:i, igold:i, ik:i):(a, a) // one partial, and then the next one
  ratio:k = ia + (igold - ia) * kgold            // from the whole number to the golden one
  kfr:k = cps * ratio
  amp:k = (kfr < 16000 ? pow(ik, -bri) : 0)
  fall:k = expseg:k(1, 9 / ik, 0.001, 1, 0.001)  // high partials die sooner, by 1, 1/2, 1/3 ...
  fade:k = pow(fall, 6 / dec)
  sig:a = poscil:a(interp(fade) * amp, kfr)
  aL:a, aR:a pan2 sig, frac(ik * 0.618034)       // the golden angle gives each one its own place
  if ik < 8 then
  aL2:a, aR2:a Partials cps, kgold, bri, dec, ib, ia + ib, igold * 1.618034, ik + 1
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4                                     // Pitch
  amp:i = p5                                     // Loudness
  gold:k init 0                                  // From Fibonacci to golden, 0 to 1
  bri:k init 0.7                                 // Dark, 0 to 2
  dec:k init 5                                   // Ringing time, 1 to 12
  room:k init 0.25                               // Room, 0 to .6
  aL:a, aR:a Partials cps, port(gold, 0.05, i(gold)), bri, dec, 1, 2, 1, 1
  env:a = linsegr:a(0, 0.003, 1, 1.5, 0)
  aL = aL * env * amp * 0.35
  aR = aR * env * amp * 0.35
  outs aL, aR
  gaL += aL * room
  gaR += aR * room
endin

instr 99                                         // the room
  aL:a, aR:a reverbsc gaL, gaR, 0.85, 9000
  outs aL, aR
  gaL = 0
  gaR = 0
endin
</CsInstruments>
<CsScore>
i 99 0   18
i 1  0   5  220    .8
i 1  1   5  330    .6
i 1  2.6 5  261.63 .7
i 1  4.2 5  392    .6
i 1  6.8 6  146.83 .9
i 1  8.4 6  440    .5
i 1  9.4 7  110    .9
e
</CsScore>
</CsoundSynthesizer>
