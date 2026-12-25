<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-crossfade-keys-modern.csd: Crossfade Two Waveforms
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // SAWTOOTH
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)  // SQUARE
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // PULSE

// toot7.orc
// i used this example simply to play with the parameters and
// get a feel for crossfade.

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.2, 0.01)
  ifunc1:i = 1                                    // initial waveform
  ifunc2:i = 2                                    // crossfade waveform
  fad1:i = 8 - (8 * p3)                           // calculate initial fade (% of dur)
  fad2:i = 8 - fad1                               // calculate remaining duration
  rel:i = 0.01                                    // set vibrato release time
  del1:i = 8 - (0.99 * 8)                         // calculate initial delay (% of dur)
  sus:i = 8 - (del1 - rel)                        // calculate remaining duration
  amp:i = 0.305

  k3:k = linseg:k(0, del1, 7, sus, 7, rel, 0)     // p6=attack time
  k2:k = oscil:k(k3, 5, 1)                        // p7=release time
  k1:k = linen:k(amp, 0.03, 8, 0.1)               // p8=vib rate
  a6:a = oscili:a(k1, note * 0.998 + k2, ifunc2)  // p9=vib depth
  a5:a = oscili:a(k1, note * 1.002 + k2, ifunc2)  // p10=vib delay (0-1)
  a4:a = oscili:a(k1, note + k2, ifunc2)          // p11=initial wave
  a3:a = oscili:a(k1, note * 0.997 + k2, ifunc1)  // p12=cross wave
  a2:a = oscili:a(k1, note * 1.003 + k2, ifunc1)  // p13=fade time
  a1:a = oscili:a(k1, note + k2, ifunc1)
  fade:k = linseg:k(1, fad1, 0, fad2, 1)
  afunc1:a = fade * (a1 + a2 + a3)
  afunc2:a = (1 - fade) * (a4 + a5 + a6)
  outall ((afunc1 + afunc2) * 0.5) * gate

endin
</CsInstruments>
<CsScore>
// toot7.sco

// in       st   dur  amp  frq       atk  rel  vbrt vbdp vbdl stw  ndw  crstm

// I1  0    8    90   8.07 .03  .1    5        7       .99        1     2    .1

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
