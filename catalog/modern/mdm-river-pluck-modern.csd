<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-river-pluck-modern.csd: River with Three Resonators
// Adam Boulanger, after Hans Mikelson. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

maxalloc 1, 6

grvb@global:a init 0

instr 1
  amp:i = 0.75 * p5 / 127
  kcps:k = cpsmidinn(p4)
  icps:i = cpsmidinn(p4)

  vol:k init 0.866142    // controller 21, 0 to 1
  cut1:k init 109.055    // controller 22, 50 to 800
  cut2:k init 286.22     // controller 23, 50 to 800
  cut3:k init 651.339    // controller 24, 440 to 880
  modpt:k init 0.662992  // controller 25, 0.6 to 1.4
  modfr:k init 0.443622  // controller 26, 0.02 to 5.4
  rvb:k init 0.251969    // controller 27, 0 to 0.5

  klfo:k = lfo:k(modpt, (rnd(0.2) * modfr) + rnd(0.09))
  plk:a = pluck(amp, kcps + klfo, icps, 0, 1)
  sig:a = dcblock2(plk)
  af1:a = reson(sig, cut1 + rnd(440), 80)
  af2:a = reson(sig, cut2 + rnd(222), 80)
  af3:a = reson(sig, cut3 + rnd(880), 80)
  balnc:a = balance(af1 + af2 + af3, sig)
  final:a = linenr:a(balnc, 0.01, 0.4, 0.5)
  dry:a = final * vol
  outs dry * 0.69, dry * 0.69
  vincr grvb, dry * rvb
endin

instr Reverb
  revtm:i = 2.3
  hidif:i = 0.2
  denorm grvb
  aout:a = reverb2(grvb, revtm, hidif)
  outs aout * 0.69, aout * 0.69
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
