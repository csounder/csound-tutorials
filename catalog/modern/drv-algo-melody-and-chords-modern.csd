<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-algo-melody-and-chords-modern.csd: Algo
// Tommy Hass. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab20@global:i = ftgen(20, 0, 8, -2, 1.0, 2.0, 3.0, 4.0, 6.0, 8.0)
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 8.00, 8.02, 8.03, 8.05, 8.07, 8.08, 8.10, 9.00, 9.02)
Tab3@global:i = ftgen(3, 0, 8, -2, 8.00, 8.02, 8.04, 8.05, 8.07, 8.09, 8.11, 9.00, 9.02)
Tab4@global:i = ftgen(4, 0, 8, -2, 8.00, 8.04, 8.07, 9.00, 0.00, 0.00)
Tab5@global:i = ftgen(5, 0, 8, -2, 8.02, 8.05, 8.09, 9.02, 0.00, 0.00)
Tab6@global:i = ftgen(6, 0, 8, -2, 7.11, 8.04, 8.07, 8.11, 0.00, 0.00)
Tab7@global:i = ftgen(7, 0, 8, -2, 7.09, 8.00, 8.05, 8.09, 0.00, 0.00)
Tab8@global:i = ftgen(8, 0, 8, -2, 7.07, 7.11, 8.02, 8.07, 8.11, 0.00, 0.00)
Tab9@global:i = ftgen(9, 0, 8, -2, 7.09, 8.00, 8.04, 8.09, 0.00, 0.00)
Tab10@global:i = ftgen(10, 0, 8, -2, 7.11, 8.02, 8.05, 8.11, 0.00, 0.00)
Tab11@global:i = ftgen(11, 0, 8, -2, 8.00, 8.04, 8.07, 8.11, 9.00, 0.00, 0.00)
Tab12@global:i = ftgen(12, 0, 8, -2, 8.02, 8.05, 8.09, 9.00, 9.02, 0.00, 0.00)
Tab13@global:i = ftgen(13, 0, 8, -2, 7.11, 8.02, 8.04, 8.07, 8.11, 9.02, 0.00, 0.00)
Tab14@global:i = ftgen(14, 0, 8, -2, 7.09, 8.00, 8.04, 8.05, 8.09, 0.00, 0.00)
Tab15@global:i = ftgen(15, 0, 8, -2, 7.07, 7.11, 8.02, 8.05, 8.07, 8.11, 0.00, 0.00)
Tab16@global:i = ftgen(16, 0, 8, -2, 7.09, 8.00, 8.04, 8.07, 8.09, 0.00, 0.00)
Tab17@global:i = ftgen(17, 0, 8, -2, 7.11, 8.02, 8.05, 8.09, 8.11, 0.00, 0.00)
Tab18@global:i = ftgen(18, 0, 8, -2, 7.09, 8.00, 8.05, 8.08, 0.00, 0.00)
Tab19@global:i = ftgen(19, 0, 8, -2, 7.07, 7.10, 8.02, 8.07, 8.10, 0.00, 0.00)

// kr     =   4410
// "Algo" Created by Tommy Hass 2011

grvb@global:a init 0

instr 1000                                                // This instrument is based on Dr. B's instrument from toot12
  iseed:i = p7
  iamp:i = ampdbfs(p4)
  direct:i = p5
  lforate:i = p6                                          // rate for lfo and random index
  itab:i = p8
  tsize:i = p9

  // Vibrato LFO
  lfoamp:k = linseg:k(0, p3, 2)
  klfo:k = oscil:k(lfoamp, 8, 1)

  // Pick a random value from f 20 (note values)
  rhythmindex:k = randh:k(int(6), lforate, iseed)
  notedur:k = table:k(abs(rhythmindex), 20)

  // Pick random notes from specified table

  // Melody                  ; Rests are randomly inserted into the melody.
  index:k = randh:k(int(tsize), notedur, iseed)
  kpitch:k = table:k(abs(index), itab)
  kamp:k = linseg:k(0, p3 * 0.01, iamp, p3 * 0.94, iamp, p3 * 0.01, 0) // amp envelope
  melody:a = foscil(kamp, cpspch(kpitch) + klfo, 1, 2, 1.5, 1) // audio oscillator

  // Chord tones
  index2:k = randh:k(int(tsize), notedur, iseed)
  pitch2:k = table:k(abs(index2), itab)
  amp2:k = linseg:k(0, p3 * 0.01, iamp, p3 * 0.94, iamp, p3 * 0.01, 0)
  chordtone1:a = foscil(amp2, cpspch(pitch2), 1, 2, 1.5, 1)

  index3:k = randh:k(int(tsize - 2), 0, iseed)
  pitch3:k = table:k(abs(index3), itab)
  amp3:k = linseg:k(0, p3 * 0.01, iamp, p3 * 0.94, iamp, p3 * 0.01, 0)
  chordtone2:a = foscil(amp3, cpspch(pitch3 - 1.00), 1, 2, 1.5, 1)

  // Bass part
  index4:k = randh:k(int(tsize - 2), 0, iseed)
  pitch4:k = table:k(abs(index4), itab)
  amp4:k = linseg:k(0, p3 * 0.01, iamp, p3 * 0.94, iamp, p3 * 0.01, 0)
  bass:a = foscil(amp4, cpspch(pitch4 - 2.00), 1, 2, 3, 1)
  ax:a = ((melody) + (chordtone1 + chordtone2 * 0.4) + (bass * 0.65)) * 0.2
  vincr grvb, ax
  outs ax, ax
endin

instr 99
  denorm grvb
  aL:a, aR:a reverbsc grvb * 0.17, grvb * 0.17, 0.92, 10000
  clear grvb
  outs aL, aR
endin
</CsInstruments>
<CsScore>
// Sine wave

// C Minor scale

// C Major scale

// C Major

// D Minor

// E Minor

// F Major

// G Major

// A Minor

// B Diminished

// C Major7

// D Minor7

// E Minor7

// F Major7

// G7

// A Minor

// B Diminished

// F Minor

// G Minor

//       p3     p4    p5        p6        p7       p8     p9

// DIATONIC TRIADS

// DIATONIC SEVENTH CHORDS

// MODAL INTERCHANGE CHORDS

i 99 0 -1

// Create a random melody based on a chord tones
// CHORD(duration)

i 1000 0 4 -4 0 4 2 4 6.

b 4
i 1000 0 4 -4 0 4 2 12 7.

b 8
i 1000 0 4 -4 0 4 2 16 7.

b12
i 1000 0 4 -4 0 4 2 15 8.

b 16
i 1000 0 4 -4 0 4 1.5 11 7.

b20
i 1000 0 2 -4 0 4 2 7 6.

b 22
i 1000 0 2 -4 0 4 2 18 6.

b 24
i 1000 0 4 -4 0 4 2 4 6.

e 50
</CsScore>
</CsoundSynthesizer>
