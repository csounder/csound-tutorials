<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-river-bright-modern.csd: River, Bright
// Adam Boulanger, after Hans Mikelson. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave

maxalloc 1, 6

grvb@global:a init 0

instr 1

  amp:i = 0.75 * p5 / 127
  kcps:k = cpsmidinn(p4)
  icps:i = cpsmidinn(p4)

  vol:k init 0.866142  // controller 21, 0 to 1
  cut1:k init 699.606  // controller 22, 50 to 800
  cut2:k init 758.661  // controller 23, 50 to 800
  cut3:k init 443.465  // controller 24, 440 to 880
  mod:k init 0.6       // controller 25, .6 to 1.4
  rvb:k init 0.251969  // controller 26, 0 to .5

  klfo:k = lfo:k(mod, 0.02 + rnd(0.09))
  plk:a = pluck(amp, kcps + klfo, icps, 0, 1)
  sig:a = dcblock2(plk)
  af1:a = reson(sig, cut1 + rnd(440), 80)
  af2:a = reson(sig, cut2 + rnd(222), 80)
  af3:a = reson(sig, cut3 + rnd(880), 80)
  balnc:a = balance(af1 + af2 + af3, sig)
  final:a = linenr:a(balnc, 0.01, 0.4, 0.5)
  dry:a = final * vol
  outs dry * 0.75, dry * 0.75
  vincr grvb, dry * rvb

endin

instr Reverb
  revtm:i = 2.6
  hidif:i = 0.2
  denorm grvb
  aout:a = reverb2(grvb, revtm, hidif) // delay for time
  outall aout * 0.75   // output the channel
  clear grvb
endin
</CsInstruments>
<CsScore>
i "Reverb" 0 14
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
