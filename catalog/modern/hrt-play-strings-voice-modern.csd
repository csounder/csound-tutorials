<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-play-strings-voice-modern.csd: Play the Voice like Strings
// Steven Cook. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gfeed@global:k init 0.98

instr 1

  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL

  pitch1:i = cpsmidinn(p4)

  resVol:k init 0.787402                 // controller 1, 0 to 1
  dryVol:k init 0.787402                 // controller 2, 0 to 1
  gfeed init 0.991937                    // controller 3, .7 to .999
  kup:k init 1.00787                     // controller 4, 1 to 2
  down:k init 0.994094                   // controller 5, 1 to .25

  res1:a = streson(inL, pitch1, gfeed)
  res2:a = streson(inL, pitch1 * 1.01 * kup, gfeed)
  res3:a = streson(inL, pitch1 * 0.99 * down, gfeed)

  resL:a = res1 + res2
  resR:a = res1 + res3

  outs ((dryVol * inL) + (resVol * resL)) * 0.094, ((dryVol * inL) + (resVol * resR)) * 0.094

endin
</CsInstruments>
<CsScore>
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
e
</CsScore>
</CsoundSynthesizer>
