<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-henon-marimba-2-modern.csd: The Henon Marimba, Longer
// John ffitch. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 513, 9, 1, 1, 90)  // cosine

grvbL@global:a init 0
grvbR@global:a init 0

instr 1                                                // MIDI version of Marimba from ffitch's Henon

  ipitch:i = cpsmidinn(p4)
  amp:i = 0.5 * p5 / 127
  cps:k = cpsmidinn(p4)

  vol:k init 0.866142                                  // controller 21, 0 to 1
  dur:i = 3.07323                                      // controller 22, .1 to 6
  sweeptime:i = 0.03                                   // controller 23, .03 to .06
  flt1cf:k init 553.543                                // controller 24, 100 to 1000
  flt2cf:k init 925.197                                // controller 25, 500 to 5000
  sweepend:i = 7.61417                                 // controller 26, 1 to 16
  dev:i = 0.57326                                      // controller 27, .012 to 1.2
  rvb:k init 0.86                                      // controller 28, 0 to .86

  env:k = expsegr:k(0.01, 0.03, amp, dur, 0.01)        // env
  sweep:k = linseg:k(32, sweeptime, 3, 0.5, sweepend)  // Sweep for mallet hit
  sig1:a = gbuzz(env, cps / 2, sweep, 0, 32, 4)
  sig2:a = gbuzz(env, cps / 2 + rnd(dev), sweep, 0, 32, 4)
  filt1:a = reson(sig1 + sig2, cps + flt1cf, cps + (50 + rnd(100)), 1)
  filt2:a = reson(filt1, cps + flt2cf, 90 + rnd(200), 1) // bpfilts in series
  aout:a = balance(filt2, sig1)

  panL:a, panR:a pan2 aout * vol, rnd(1)

  outs panL * 0.34, panR * 0.34

  vincr grvbL, panL * rvb
  vincr grvbR, panR * rvb

endin

instr verb
  denorm grvbL, grvbR
  aL:a, aR:a freeverb grvbL, grvbR, 0.9, 0.35, sr, 0
  outs aL * 0.34, aR * 0.34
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
