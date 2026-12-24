<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-fm-pan-modern.csd: FM with a Knob for the Index
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // GEN10
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 8192, 1)  // GEN7
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)  // GEN7
Tab4@global:i = ftgen(4, 0, 8192, 21, 1)  // GEN21

instr 1                            // FM pan

  cps:i = cpsmidinn(p4)
  amp:i = 0.394 * p5 / 127
  ctrl:k = 10.0787                 // controller 2, 0 to 20
  ctrl = port(ctrl, 0.1)
  kpan:k init 0.503937             // controller 3, 0 to 1
  env:k = linsegr:k(0, 0.01, amp, 2, amp * 0.5, 1, amp * 0.2, 0.25, 0)
  env2:k = expon:k(19, 2, 1)       // Index of Modulation Envelope
  afm:a = foscil(env, cps, 1, 0.5, env2 + ctrl, 1) // Generates Sound

  left:a = afm * (sqrt(1 - kpan))  // Pan Left
  right:a = afm * (sqrt(kpan))     // Pan Right
  outs left, right                 // Outs the Signals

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
