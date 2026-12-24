<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-class7-modern.csd: Class 7: Crossfade
// Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // SAWTOOTH
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)  // SQUARE
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // PULSE

instr 7

  ifunc1:i = p11                                  // initial waveform
  ifunc2:i = p12                                  // crossfade waveform

  fad1:i = p3 - (p13 * p3)                        // calculate initial fade (% of dur)
  fad2:i = p3 - fad1                              // calculate remaining duration

  rel:i = 0.01                                    // set vibrato release time
  del1:i = p3 - (p10 * p3)                        // calculate initial delay (% of dur)
  sus:i = p3 - (del1 - rel)                       // calculate remaining duration

  amp:i = ampdbfs(p4)
  iscale:i = amp * 0.166                          // p4=amp
  note:i = cpspch(p5)                             // p5=freq

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0)   // p6=attack time
  k2:k = oscil:k(k3, p8, 1)                       // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)              // p8=vib rate
  a6:a = oscili:a(k1, note * 0.998 + k2, ifunc2)  // p9=vib depth
  a5:a = oscili:a(k1, note * 1.002 + k2, ifunc2)  // p10=vib delay (0-1)
  a4:a = oscili:a(k1, note + k2, ifunc2)          // p11=initial wave
  a3:a = oscili:a(k1, note * 0.997 + k2, ifunc1)  // p12=cross wave
  a2:a = oscili:a(k1, note * 1.003 + k2, ifunc1)  // p13=fade time
  a1:a = oscili:a(k1, note + k2, ifunc1)

  fade:k = linseg:k(1, fad1, 0, fad2, 1)

  afunc1:a = fade * (a1 + a2 + a3)
  afunc2:a = (1 - fade) * (a4 + a5 + a6)

  outall (afunc1 + afunc2) * 0.5

  // i used this example simply to play with the parameters and
  // get a feel for crossfade.

endin
</CsInstruments>
<CsScore>
// toot7.sco

//in st dur amp  frq  atk rel vbrt vbdp vbdl stw ndw crstm
i 7  0  8   10.6 8.07 .03 .1  5    7    .99  1   2   .1
i 7  9  8   .    8.09 .03 .1  5    .    .99  .   3   .1
i 7  18 8   .    8.07 .03 .1  5    .    .99  .   4   .1
e
</CsScore>
</CsoundSynthesizer>
