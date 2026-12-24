<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-inflmaskingnoisepitch-modern.csd: Noise Shifts the Pitch
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE WAVE

// influence of masking noise on pitch
// the pitch of a tone is influenced  by the presence of masking noise or anoth
// er tone near to it in frequency. if the interfering tone has a lower frequency
// an upward shift in the test tone is always observed. if the inyterfering tone
// has a higher frequency, a downward shift is observed, at least at low fre
// quency (< 300HZ). similarly, a band of interfering noise produces an upward
// shift in a test tone if the frequency of the noise is lower.
// in this demonstration, a 1000HZ tone, 500ms in duration and partially masked
// by noise low-pass filtered at 900HZ, alternates with an identical tone, pre
// sented without masking noise. the tone partially masked by noise of lower fre
// quency appears slightly higher in pitch (do you agree?). when the noise is
// turned off, it is clear that the two tones were identical.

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

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  anoise:a = randi:a(k1, 0.5 * ifc)  // noise with a bandwidth from 400HZ - 1200HZ
  a1:a = oscil:a(anoise, ifc, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// INFLUENCE OF MASKING NOISE ON PITCH
//    p1      p2      p3    p4       p5
//inst strt dur amp freq
i 1    1.0  .5  -5  1000
i 1    2.0  .5  -5  1000
i 2    2.0  .5  -10 800
i 1    3.0  .5  -5  1000
i 1    4.0  .5  -5  1000
i 2    4.0  .5  -10 800
i 1    5.0  .5  -5  1000
i 1    6.0  .5  -5  1000
i 2    6.0  .5  -10 800
i 1    7.0  .5  -5  1000
i 1    8.0  .5  -5  1000
i 2    8.0  .5  -10 800
i 1    9.0  .5  -5  1000
i 1    10.0 .5  -5  1000
i 2    10.0 .5  -10 800
i 1    11.0 .5  -5  1000
i 1    12.0 .5  -5  1000
i 2    12.0 .5  -10 800
i 1    13.0 .5  -5  1000
i 1    14.0 .5  -5  1000
i 1    15.0 .5  -5  1000
i 1    16.0 .5  -5  1000
i 1    17.0 .5  -5  1000
e
</CsScore>
</CsoundSynthesizer>
