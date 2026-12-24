<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-masking-modern.csd: Masked before It Begins
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // SINE WAVE

// backward and forward masking

// masking can occur even when the tone and the masker are not simultaneous. forward masking refers
// to the masking of a tone by a sound that ends a short time (up to about 10 or 30 ms) before the
// tone begins. forward masking suggests that recenty stimulated sensors are not as sensitive as fully
// rested sensors. backward masking refers to the masking of a tone by a sound that begins a few mil
// liseconds after the tone has ended. a tone can be masked by noise that begins up to 10ms later, al
// though the amount of masking decreases as the time interval increases. backward masking apparently
// occurs at higher centers of processing in the nervous system where the neural correlates of the
// later-occuring stimulus of greater intensity overtake and interfere with those of the weaker sti
// mulus.
// a 10 ms sinusoidal tone of 2000HZ will be presented to the listener(s) in 10 decreasing steps of
// 4db without a masker. next the 2000HZ signal is followed after a time gap (t) by 250ms bursts of
// noise (1900 - 2100). the time gap (t) is successively 100ms, 20ms, and 0.

// header

instr 1

  amp:i = ampdbfs(p4)                // p4 = amplitude in db
  freq:i = p5                        // p5 = frequency

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  a1:a = oscili:a(k1, freq, 1)
  outs a1, a1
endin

instr 2

  amp:i = ampdbfs(p4)                // p4 = amplitude in db
  ifc:i = p5                         // p5 = frequency

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  anoise:a = randi:a(k1, 0.2 * ifc)  // noise with a bandwidth from 1600HZ - 2400HZ
  a1:a = oscil:a(anoise, ifc, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// BACKWARD/FORWARD MASKING

// 2000HZ AT -4DB DECREASING STEPS
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    1.0  .01 -4  2000
i 1    1.6  .01 -8  2000
i 1    2.2  .01 -12 2000
i 1    2.8  .01 -16 2000
i 1    3.4  .01 -20 2000
i 1    4.0  .01 -24 2000
i 1    4.6  .01 -28 2000
i 1    5.2  .01 -32 2000
i 1    5.8  .01 -36 2000
i 1    6.4  .01 -40 2000
s

// BACKWARD MASKING

// 2000HZ WITH MASKING AT 100 MS
//    p1      p2      p3    p4       p5
//inst strt  isus amp ifc
i 2    1.00  .25  -4  2000
i 1    1.25  .01  -4  2000
i 2    1.36  .25  -4  2000
i 2    2.00  .25  -4  2000
i 1    2.25  .01  -8  2000
i 2    2.36  .25  -4  2000
i 2    3.00  .25  -4  2000
i 1    3.25  .01  -12 2000
i 2    3.36  .25  -4  2000
i 2    4.00  .25  -4  2000
i 1    4.25  .01  -16 2000
i 2    4.36  .25  -4  2000
i 2    5.00  .25  -4  2000
i 1    5.25  .01  -20 2000
i 2    5.36  .25  -4  2000
i 2    6.00  .25  -4  2000
i 1    6.25  .01  -24 2000
i 2    6.36  .25  -4  2000
i 2    7.00  .25  -4  2000
i 1    7.25  .01  -28 2000
i 2    7.36  .25  -4  2000
i 2    8.00  .25  -4  2000
i 1    8.25  .01  -32 2000
i 2    8.36  .25  -4  2000
i 2    9.00  .25  -4  2000
i 1    9.25  .01  -36 2000
i 2    9.36  .25  -4  2000
i 2    10.00 .25  -4  2000
i 1    10.25 .01  -40 2000
i 2    10.36 .25  -4  2000
s

// 2000HZ WITH MASKING AT 20 MS
//    p1      p2      p3    p4       p5
//inst strt  isus amp ifc
i 2    1.00  .25  -4  2000
i 1    1.25  .01  -4  2000
i 2    1.28  .25  -4  2000
i 2    2.00  .25  -4  2000
i 1    2.25  .01  -8  2000
i 2    2.28  .25  -4  2000
i 2    3.00  .25  -4  2000
i 1    3.25  .01  -12 2000
i 2    3.28  .25  -4  2000
i 2    4.00  .25  -4  2000
i 1    4.25  .01  -16 2000
i 2    4.28  .25  -4  2000
i 2    5.00  .25  -4  2000
i 1    5.25  .01  -20 2000
i 2    5.28  .25  -4  2000
i 2    6.00  .25  -4  2000
i 1    6.25  .01  -24 2000
i 2    6.28  .25  -4  2000
i 2    7.00  .25  -4  2000
i 1    7.25  .01  -28 2000
i 2    7.28  .25  -4  2000
i 2    8.00  .25  -4  2000
i 1    8.25  .01  -32 2000
i 2    8.28  .25  -4  2000
i 2    9.00  .25  -4  2000
i 1    9.25  .01  -36 2000
i 2    9.28  .25  -4  2000
i 2    10.00 .25  -4  2000
i 1    10.25 .01  -40 2000
i 2    10.28 .25  -4  2000
s

// 2000HZ WITH MASKING AT 0 MS
//    p1      p2      p3    p4       p5
//inst strt  isus amp ifc
i 2    1.00  .25  -4  2000
i 1    1.25  .01  -4  2000
i 2    1.26  .25  -4  2000
i 2    2.00  .25  -4  2000
i 1    2.25  .01  -8  2000
i 2    2.26  .25  -4  2000
i 2    3.00  .25  -4  2000
i 1    3.25  .01  -12 2000
i 2    3.26  .25  -4  2000
i 2    4.00  .25  -4  2000
i 1    4.25  .01  -16 2000
i 2    4.26  .25  -4  2000
i 2    5.00  .25  -4  2000
i 1    5.25  .01  -20 2000
i 2    5.26  .25  -4  2000
i 2    6.00  .25  -4  2000
i 1    6.25  .01  -24 2000
i 2    6.26  .25  -4  2000
i 2    7.00  .25  -4  2000
i 1    7.25  .01  -28 2000
i 2    7.26  .25  -4  2000
i 2    8.00  .25  -4  2000
i 1    8.25  .01  -32 2000
i 2    8.26  .25  -4  2000
i 2    9.00  .25  -4  2000
i 1    9.25  .01  -36 2000
i 2    9.26  .25  -4  2000
i 2    10.00 .25  -4  2000
i 1    10.25 .01  -40 2000
i 2    10.26 .25  -4  2000
s

// FORWARD MASKING

// 2000HZ WITH MASKING AT 100 MS
//    p1      p2      p3    p4       p5
//inst strt  isus amp ifc
i 2    1.00  .25  -4  2000
i 2    1.45  .25  -4  2000
i 1    1.80  .01  -4  2000
i 2    2.00  .25  -4  2000
i 2    2.45  .25  -4  2000
i 1    2.80  .01  -8  2000
i 2    3.00  .25  -4  2000
i 2    3.45  .25  -4  2000
i 1    3.80  .01  -12 2000
i 2    4.00  .25  -4  2000
i 2    4.45  .25  -4  2000
i 1    4.80  .01  -16 2000
i 2    5.00  .25  -4  2000
i 2    5.45  .25  -4  2000
i 1    5.80  .01  -20 2000
i 2    6.00  .25  -4  2000
i 2    6.45  .25  -4  2000
i 1    6.80  .01  -24 2000
i 2    7.00  .25  -4  2000
i 2    7.45  .25  -4  2000
i 1    7.80  .01  -28 2000
i 2    8.00  .25  -4  2000
i 2    8.45  .25  -4  2000
i 1    8.80  .01  -32 2000
i 2    9.00  .25  -4  2000
i 2    9.45  .25  -4  2000
i 1    9.80  .01  -36 2000
i 2    10.00 .25  -4  2000
i 2    10.45 .25  -4  2000
i 1    10.80 .01  -40 2000

s

// 2000HZ WITH MASKING AT 20 MS
//    p1      p2      p3    p4       p5
//inst strt  isus amp ifc
i 2    1.00  .25  -4  2000
i 2    1.45  .25  -4  2000
i 1    1.72  .01  -4  2000
i 2    2.00  .25  -4  2000
i 2    2.45  .25  -4  2000
i 1    2.72  .01  -8  2000
i 2    3.00  .25  -4  2000
i 2    3.45  .25  -4  2000
i 1    3.72  .01  -12 2000
i 2    4.00  .25  -4  2000
i 2    4.45  .25  -4  2000
i 1    4.72  .01  -16 2000
i 2    5.00  .25  -4  2000
i 2    5.45  .25  -4  2000
i 1    5.72  .01  -20 2000
i 2    6.00  .25  -4  2000
i 2    6.45  .25  -4  2000
i 1    6.72  .01  -24 2000
i 2    7.00  .25  -4  2000
i 2    7.45  .25  -4  2000
i 1    7.72  .01  -28 2000
i 2    8.00  .25  -4  2000
i 2    8.45  .25  -4  2000
i 1    8.72  .01  -32 2000
i 2    9.00  .25  -4  2000
i 2    9.45  .25  -4  2000
i 1    9.72  .01  -36 2000
i 2    10.00 .25  -4  2000
i 2    10.45 .25  -4  2000
i 1    10.72 .01  -40 2000

s

// 2000HZ WITH MASKING AT 0 MS
//    p1      p2      p3    p4       p5
//inst strt  isus amp ifc
i 2    1.00  .25  -4  2000
i 2    1.45  .25  -4  2000
i 1    1.70  .01  -4  2000
i 2    2.00  .25  -4  2000
i 2    2.45  .25  -4  2000
i 1    2.70  .01  -8  2000
i 2    3.00  .25  -4  2000
i 2    3.45  .25  -4  2000
i 1    3.70  .01  -12 2000
i 2    4.00  .25  -4  2000
i 2    4.45  .25  -4  2000
i 1    4.70  .01  -16 2000
i 2    5.00  .25  -4  2000
i 2    5.45  .25  -4  2000
i 1    5.70  .01  -20 2000
i 2    6.00  .25  -4  2000
i 2    6.45  .25  -4  2000
i 1    6.70  .01  -24 2000
i 2    7.00  .25  -4  2000
i 2    7.45  .25  -4  2000
i 1    7.70  .01  -28 2000
i 2    8.00  .25  -4  2000
i 2    8.45  .25  -4  2000
i 1    8.70  .01  -32 2000
i 2    9.00  .25  -4  2000
i 2    9.45  .25  -4  2000
i 1    9.70  .01  -36 2000
i 2    10.00 .25  -4  2000
i 2    10.45 .25  -4  2000
i 1    10.70 .01  -40 2000
e
</CsScore>
</CsoundSynthesizer>
