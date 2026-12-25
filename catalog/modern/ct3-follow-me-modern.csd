<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-follow-me-modern.csd: Follow My Pitch
// Jason Adams. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

// +   +
// + jason adams.... nice guy... does music +
// ++++++++++++++++++++++++++++++++++++++++++++++    acoustic pitch tracker with MIDI control

grvb@global:a init 0

instr 1

  a1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input

  kp:k, ka:k ptrack a1, 2048            // pitch track of bass, hop size controls accuracy of freq & rhythm response
  cps:k = port(kp, 0.01)
  amp:k = port(ka, 0.01)
  lfodel:i = 0.2
  lfodepth:i = 0.005
  lfofunc:i = 1                         // random lfo action on the mod index
  lfofreq:i = 2.000

  timout 0, lfodel, output
  lfoctl:k = linenr:k(1, 0.05, 0.5, 0.01)
  rndz:k = randi:k(0.01, 15)
  klfo:k = oscil:k(lfoctl * lfodepth + rndz, lfofreq * lfoctl, lfofunc)
output:

  kdb:k = ampdb(amp)

  kc1:k init 1.01575                    // controller 20, 1 to 3
  kc2:k init 22.6693                    // controller 21, 2 to 127
  ndx:k init 47.1102                    // controller 22, 1 to 123
  fn1:i = 1

  rvb:i = p4                            // reverb
  if (kdb > 0.05) kgoto printit         // makeshift logic gate.... help from Mike Moser-Booth
  kdb = 0

printit:
  aout:a = foscili(kdb * 0dbfs, cps, kc1, kc2, ndx * klfo, fn1) // synth responding to Amplitude and Frequency of bass

  outs aout * 0.87, aout * 0.87

  grvb = grvb + (aout * rvb)
endin

instr 199                               // global reverb
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5

  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb * 0.87, rvb * 0.87
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 199 0 36 3 .1  // global reverb on

i 1 0 36 .1  // instrument on
e
</CsScore>
</CsoundSynthesizer>
