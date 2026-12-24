<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-river-reson-modern.csd: River, with Feedback
// Adam Boulanger, after Hans Mikelson. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // GEN10/Sine

grvb@global:a init 0

instr 1                                 // Reson Pluck

  block2:a init 0
  block3:a init 0
  amp:i = 0dbfs * p5 / 127
  cps:i = cpsmidinn(p4)
  res:k init 699.606                    // controller 2, 50 to 800
  res2:k init 1349.21                   // controller 3, 50 to 800
  blk3mod:k init 0.00771732             // controller 4, 0.0 to .99
  mod:k init 1.6                        // controller 5, 1.6 to 15.7
  mod = lfo:k(10, 0.02)
  rvbsend:i = 0.503937                  // controller 6, 0 to 1
  blk:a = pluck(amp, cps + mod, cps, 0, 1)
  block2 = blk - block3 + blk3mod * block2 // this is a DC blocking filter
  block3 = blk                          // used to prevent drift away from
  sig:a = block2                        // zero.
  af1:a = reson(sig, res, 80)
  af2:a = reson(sig, res2, 80)
  af3:a = reson(sig, 440, 80)
  balnc:a = balance(0.8 * af1 + af2 + 0.4 * af3 + 0.4 * sig, sig)
  final:a = linenr:a(balnc, 0.01, 0.4, 0.5)
  outall final * 0.19
  grvb = grvb + (final * (0.2 + rvbsend))

endin

instr 11                                // Reverb

  dur:i = p3
  revtm:i = p4
  hidif:i = p5
  aout:a = reverb2(grvb, revtm, hidif)  // delay for time
  outall aout * 0.19                    // output the channel
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 11 0 14 4.6 .18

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
