<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-scales-on-a-string-modern.csd: Four Tunings on a Plucked String
// Joachim Heintz. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// plucked string instead of sine waves

// ;scales to be played
// Scale 1: Equal-tempered Half Tones (12 steps per octave)
gHalfTones@global:i = ftgen(1, 0, -12, -2, 0, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1100)
// Scale 2: Third Tones (18 steps per octave)
gThirTones@global:i = ftgen(2, 0, -18, -2, 0, 66.67, 133.33, 200, 266.67, 333.33, 400, 466.67, 533.33, 600, 666.67, 733.33, 800, 866.67, 933.33, 1000, 1066.67, 1133.33)
// Scale 3: Quarter Tones (24 steps per octave)
gQuarTones@global:i = ftgen(3, 0, -24, -2, 0, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950, 1000, 1050, 1100, 1150)
// Scale 4: Indian Sruti (22 steps per octave)
gSruti@global:i = ftgen(4, 0, -22, -2, 0, 90, 112, 182, 204, 294, 316, 386, 408, 498, 520, 490, 610, 702, 792, 814, 884, 906, 996, 1018, 1088, 1110)

instr 1
  // ;input
  key:i = p4
  vel:i = (p5 / 127 * 0dbfs)
  kreftone:k init 60                       // Key of the reference tone, 36 to 84
  ktunfreq:k init 261.63                   // Frequency of the reference tone, 100 to 440
  kscale:k init 0                          // Scale (0 half tones, 1 third tones, 2 quarter tones, 3 sruti), 0 to 3
  ireftone:i = i(kreftone)
  itunfreq:i = i(ktunfreq)
  iscale:i = i(kscale) + 1                 // menu item 0 selects function table 1 etc
  // ;calculation
  tablen:i = ftlen(iscale)
  oct:i = floor((p4 - ireftone) / tablen)  // oktavlage
  ndx1:i = (p4 - ireftone) % tablen        // correct values > 0 but negative for < 0

  ndx:i = (ndx1 < 0 ? tablen + ndx1 : ndx1) // so instead of -1 we get 17 now
  cent1:i = tab_i(ndx, iscale)             // get the correct value from the centlist ...
  icent:i = cent1 + (oct * 1200)           // and modify it by the octave position
  freq:i = itunfreq * cent(icent)          // get the frequency
  note:a = pluck(vel, freq, freq, 0, 1)
  env:k = linsegr:k(1, 1, 1, 0.1, 0)
  outall (note * env) * 0.46
  // ;show output
  Skey:S = sprintf("%d", key)

  Scale:S = sprintf("%d", iscale)

  Steps:S = sprintf("%d", tablen)

  Sindx:S = sprintf("%d", ndx)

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
