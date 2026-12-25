<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-gendyc-keys-modern.csd: gendyc on the Keyboard
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  // kampscl init 1
  // kdurscl init 1

  initcps:k init 1
  num:k init 1
  adpar:k init 0.4
  ddpar:k init 0.4

  cps:i = cpsmidinn(p4)
  iamp:i = 0.4 * p5 / 127
  kamp:k init 0.503937    // controller 21, 0 to 1
  ampdist:k init 0        // controller 22, 0 to 6
  durdist:k init 0        // controller 22, 0 to 6

  // kadpar midic7 24, .0001,1
  // kddpar  midic7 25, .0001,1

  minfreq:k init 2.13976  // controller 23, .25 to 4
  maxfreq:k init cps * 0.01 + (cps * 4 - (cps * 0.01)) * 32 / 127 // controller 24, icps*.01 to icps*4

  initcps init 6.79528    // controller 25, 1 to 24
  num init 1.1811         // controller 26, 1 to 24

  ampscl:k init 0.503937  // controller 27, 0 to 1
  durscl:k init 0.503937  // controller 28, 0 to 1

  aout:a = gendyc:a(iamp * kamp, ampdist, durdist, adpar, ddpar, cps, maxfreq, ampscl, durscl, i(initcps), num)

  outs aout, aout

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
