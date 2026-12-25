<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wavetable-harmonics-modern.csd: Four Wavetables with Powers of One Envelope
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab6@global:i = ftgen(6, 0, 8193, -9, 1, 1, 0)
Tab7@global:i = ftgen(7, 0, 8193, -9, 2, .9, 0, 3, .8, 0)
Tab8@global:i = ftgen(8, 0, 8193, -9, 4, .7, 0, 5, .6, 0, 6, .5, 0, 7, .4, 0)
Tab9@global:i = ftgen(9, 0, 8193, -9, 8, .3, 0, 9, .2, 0, 10, .1, 0)

// wt.orc (in the design subdirectory on the CD-ROM)

instr 13

  amp:i = p4                                 // p4 controls the amplitude
  freq:i = p5                                // input pitch in Hertz
  iwt1:i = 6                                 // set wavetable numbers
  iwt2:i = 7
  iwt3:i = 8
  iwt4:i = 9

  mp1:a = linseg:a(0, 0.001, 0, 0.03, 1, p3 - 0.061, 0.9, 0.03, 0, 1, 0) // amplitude envelopes
  mp2:a = mp1 * mp1
  mp3:a = mp2 * mp1
  mp4:a = mp3 * mp1

  awt1:a = oscili:a(mp1, freq, iwt1)         // signal 1
  awt2:a = oscili:a(mp2, freq, iwt2)         // signal 2
  awt3:a = oscili:a(mp3, freq, iwt3)         // signal 3
  awt4:a = oscili:a(mp4, freq, iwt4)         // signal 4

  sig:a = (awt1 + awt2 + awt3 + awt4) * amp  // combine signal
  outall sig                                 // output signal
endin
</CsInstruments>
<CsScore>
// wt.sco - use with wt.orc (in the design subdirectory on the CD-ROM)

// p1     p2      p3     p4      p5
//inst start dur amp  Hertz
i 13   1     4   .122 392  // G4 - G above middle C
end
</CsScore>
</CsoundSynthesizer>
