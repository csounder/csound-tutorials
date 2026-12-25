<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-random-timbre-modern.csd: A New Timbre on Each Key
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, .5, .333, .25, .2, .125, .0625, .03, .01, .005)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, 0, .6, 0, .3, 0, .2)  // AUDIO FUNCTION
Tab3@global:i = ftgen(3, 0, 2048, 10, 0, 0, 0, 1, 1, 1)  // AUDIO FUNCTION
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, .5, .2, .1, .05, .02)  // AUDIO FUNCTION
Tab5@global:i = ftgen(5, 0, 2048, 10, 1, 0, .2, 0, .1)  // AUDIO FUNCTION
Tab6@global:i = ftgen(6, 0, 2048, 10, 1, 1)
Tab7@global:i = ftgen(7, 0, 2048, 10, 0, 0, 1, 0, 1, 1)  // AUDIO FUNCTION
Tab8@global:i = ftgen(8, 0, 2048, 10, 0, 0, 0, 1, 1, 1)  // AUDIO FUNCTION
Tab9@global:i = ftgen(9, 0, 2048, 10, 0, 1, 0, .5, .4)  // AUDIO FUNCTION
Tab10@global:i = ftgen(10, 0, 2048, 10, 1, 0, 0, 0, 0, .3, .1)  // AUDIO FUNCTION

grvb@global:a init 0

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

instr 1

  rev:k init 0.2                                          // controller 22, 0 to .4

  cps:i = cpsmidinn(p4)
  iamp:i = 0.25 * p5 / 127
  ifn:i = rnd(9.5) + 1
  // print ifn
  ipan:i = rnd(1.1) * 0.9
  // print ipan
  atk:i = rnd(0.02) + 0.003
  detune:i = 2.5                                          // controller 21, 0 to 5
  kmp:k = linsegr:k(0, atk, iamp, 1, iamp * 0.2, 10, iamp * 0.2, atk * 8, 0) // **use relase < 7 secs
  amp:a = interp(kmp)
  a1:a = oscili:a(amp, cps, ifn)
  a2:a = oscili:a(amp, cps * (1 + 0.0017 * detune), ifn)
  a3:a = oscili:a(amp, cps * (1 + 0.003 * detune), ifn)
  a4:a = oscili:a(amp, cps * (1 + 0.00441 * detune), ifn)
  mix:a = a1 + a2 + a3 + a4

  grvb = grvb + (mix * rev)

  outs (mix * ipan) * 0.64, (mix * (1 - ipan)) * 0.64

endin

instr 2                                                   // reverb instrument

  rev:a = nreverb(grvb, 2.1, 0.1)
  outs rev * 0.64, rev * 0.64
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 2 0 14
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
