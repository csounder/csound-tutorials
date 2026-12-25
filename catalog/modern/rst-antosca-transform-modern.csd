<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-antosca-transform-modern.csd: One Wave Becomes Another
// Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // Sawtooth
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)  // Square
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // Pulse

// transform3.orc          ; wave transform

grvbsig@global:a init 0                 // global audio reverb signal initialization

// p4  =   amp
// p5  =   freq
// p6  =   attack time
// p7  =   release time
// p8  =   vibrato rate
// p9  =   vibrato depth
// p10  =   vibrato delay (0-1)
// p11 =   initial waveform
// p12 =   destination waveform
// p13 =   length of crossfade

instr 1                                 // the transform

  transwv1:i = p11                      // initial waveform
  transwv2:i = p12                      // crossfade waveform

  fad1:i = p3 - (p13 * p3)              // calculate initial fade (% of dur)
  fad2:i = p3 - fad1                    // calculate remaining duration
  // ifad1 + ifad2 = p3

  rel:i = 0.01                          // set vibrato release time
  del1:i = p3 - (p10 * p3)              // calculate initial delay (% of dur)
  sus:i = p3 - (del1 - rel)             // calculate remaining duration

  amp:i = ampdbfs(p4)                   // converts dB to amp value
  iscale:i = amp * 0.075                // scales amp at init to prevent overload
  note:i = cpspch(p5)                   // converts pitchclass to Hz

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0) // line seg gen to control delay
  k2:k = oscil:k(k3, p8, 1)             // vibrato
  k1:k = linseg:k(0, p3 / 3, 1.5, p3 / 3, 0.5, p3 / 3, 0) // eg for oscils a1 - a6

  a6:a = oscil:a(iscale * k1, note * 0.65 + k2, transwv2) // oscillators with vibrato added
  a5:a = oscil:a(iscale * k1, note * 1.5 + k2, transwv2)
  a4:a = oscil:a(iscale * k1, note + k2, transwv2)
  a3:a = oscil:a(iscale * k1, note * 0.600 + k2, transwv1)
  a2:a = oscil:a(iscale * k1, note * 2 + k2, transwv1)
  a1:a = oscil:a(iscale * k1, note + k2, transwv1)

  fade:k = linseg:k(0, fad1, 1, fad2, 0) // xfade control

  sig1:a = fade * (a1 + a2 + a3)        // xfade applied to transwv1
  sig2:a = (1 - fade) * (a4 + a5 + a6)  // inverted xfade applied to transwv2

  k4:k = oscil:k(1, 1 / p3, p12)        // pan controller
  outs1 (sig1 + sig2) * k4              // left output of direct audio
  outs2 (sig1 + sig2) * (1 - k4)        // right output of direct audio
  grvbsig = grvbsig + sig1 + sig2       // add audio to audio receiver prior to pan
endin

instr 99                                // global reverb instrument

  rvbtime:i = p4                        // seconds for signal to decay 60 dB

  sig2:a = reverb(grvbsig, rvbtime)     // put global sig into reverb
  outs1 sig2                            // output reverb signal left
  outs2 sig2                            // output reverb signal right
  grvbsig = 0                           // reinitialize
endin
</CsInstruments>
<CsScore>
// TRANSFORM3.SCO

// P1  p2  p3  p4  p5  p6  p7  p8  p9  p10  p11  p12  p13
//instr strt dur amp   frq   atk rel vbrt vbdp vbdl initwv endwv xfdtm
i 1     0    16  -16.6 8.2   .75 2   .2   3    .5   4      3     2.5
i 1     14.5 17  >     8.165 1   2.5 1    4    .75  1      4     4
i 1     29   13  >     8.2   2.5 1.5 2    5    .85  2      1     3
i 1     34   10  -10.6 8.245 1.5 3   4    7    .99  2      4     6

// p1  p2  p3  p4
//instr strt dur  rvbtm
i 99    0    44   8
i 99    14.5 29.5 8
i 99    29   15   8
i 99    33   11   8
e
</CsScore>
</CsoundSynthesizer>
