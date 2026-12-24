<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-henon-marimba-modern.csd: The Marimba of the Hénon Map
// John ffitch. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 513, 9, 1, 1, 90)  // cosine

grvbL@global:a init 0
grvbR@global:a init 0

instr 1                                             // MIDI version of Marimba from ffitch's Henon

  ipitch:i = cpsmidinn(p4)
  amp:i = 0.5 * p5 / 127
  cps:k = cpsmidinn(p4)

  vol:k init 0.866142                               // controller 21, 0 to 1
  dur:i = 2.64646                                   // controller 22, .1 to 5
  ibuzsweep:i = 0.0350394                           // controller 23, .03 to .05
  flt1cf:k init 170.866                             // controller 24, 100 to 1000
  flt2cf:k init 1255.91                             // controller 25, 500 to 2000
  flt3cf:k init 1366.14                             // controller 26, 500 to 6000
  kpan:k = 0.503937                                 // controller 27, 0 to 1
  kpan = port(kpan, 0.01)
  rvb:k init 0.302362                               // controller 28, 0 to .6

  env:k = expsegr:k(0.0001, 0.03, amp, dur, 0.0001) // env
  kbuzsweep:k = linseg:k(32, ibuzsweep, 3, 0.5, 2)  // Sweep for mallet hit

  sig:a = gbuzz(env, cps, kbuzsweep, 0, 5, 4)

  fltswp1:k = linseg:k(rnd(500), rnd(ibuzsweep), rnd(10), 0.5, rnd(1))
  fltswp2:k = linseg:k(rnd(1000), rnd(ibuzsweep), rnd(20), 0.5, rnd(2))
  filt1:a = reson(sig, (cps + flt1cf) + fltswp1, 50 + rnd(100), 1)
  filt2:a = reson(filt1, (cps + flt2cf) + fltswp2, 90 + rnd(200), 1)

  fltswp3:k = linseg:k(rnd(5000), rnd(ibuzsweep), rnd(30), 0.5, rnd(3))
  filt3:a = reson(sig, (cps + flt3cf) + fltswp3, 150 + rnd(300), 1)

  filtmix:a = filt2 + (filt3 * 0.6)

  aout:a = balance(filtmix, sig)

  // apanL, apanR      pan2 aout*kvol, kpan  ; Controller Panning
  panL:a, panR:a pan2 aout * vol, rnd(1)            // Random Panning

  outs panL * 0.7, panR * 0.7

  vincr grvbL, panL * rvb
  vincr grvbR, panR * rvb

endin

instr verb
  denorm grvbL, grvbR
  aL:a, aR:a freeverb grvbL, grvbR, 0.9, 0.35, sr, 0
  outs aL * 0.7, aR * 0.7
  clear grvbL, grvbR
endin
</CsInstruments>
<CsScore>
i "verb" 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
