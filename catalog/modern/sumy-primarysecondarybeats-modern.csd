<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-primarysecondarybeats-modern.csd: Two Kinds of Beats
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// primary and secondary beats
// if two pure tones have slightly different frequencies F1 and F2 = F1 + (delta)f, the phase difference
// (pheta)2 - (pheta)1 changes continuosly with time. the amplitude of the resultant tone varies between
// A1 + A2 and A1 - A2, where A1 and A2 are the individual amplitudes. these slow periodic variations in
// amplitude at frequency (delta)f are called "beats", or perhaps we should say "primary beats", to dis
// tinguish them from second-order beats, that will be described in the next paragraph. beats are easily
// heard when (delta)f is less than 10HZ, and may be perceived up to about 15HZ.
// a sensation of beats also occurs when the frequencies of two tones F1 and F2 are nearly, but not
// quite, in a simple ratio. if F2 = 2F1 + (*) 'mistuned octave', beats are heard at a frequency (*).
// in general, when F2 = (n/m)F1 + (*), m(*) beats occur each second. these are called "second-order
// beats" or "beats of mistuned consances", because the relationship F2 = (n/m)F1, where n  and m are
// intergers, defines constant musical intervals, such as a perfect fifth (3/2), a perfect fourth (4/3),
// a major third (5/4), etc.
// primary beats can be easily understood as an example of linear superposition in the ear. second-order
// beats between pure tones are not quite so easy to explain, however helmholtz (1877) adopted an ex
// planation based on combination tones., but an explanation by means of aural harmonics was favored
// by others, including wegel and lane (1924). this theory, which explains second-order beats as result
// ing from primary beats between aural harmonics of F1 and F2, predicts the correct frequency MF2 - NF1
// but cannot explain why the aural harmonics themselves are not heard (lawrence and yantis, 1957).
// an explanation which does not require nonlinear distortion in the ear is favored by plomp (1966) and
// others. according to this theory, the ear recognizes periodic variations in waveform, probably as a
// periodicity in nerve impulses evoked when the displacement of the basilar membrane exceeds a critical
// value. this implies that simple tones can interfere over much larger frequency differences than the
// critical bandwidth, and also that the ear can dtect changing phase ( even though it is a poor detec
// tor of phase in the steady state).
// beats of mistuned consonances have long been used by piano tuners, for example, to tune fifths,
// fourths, and even octaves on the piano. violinists also make use of them in tuning their instruments.
// in the case of musical tones, however, primary beats between harmonics occur at the same rate as
// second-order beats, and the two types of beats cannot be distinguished.
// in the first example, pure tones having frequencies of 1000 and 1004HZ are presented together, giving
// rise to primary beats at a 4-HZ rate.
// in the next example, tones with frequencies of 2004HZ, 1502HZ, and 1334.67HZ are combined with a
// 1000HZ tone to give secondary beats at a 4-HZ rate (n/m = 2/1, 3/2, and 4/3, respectively). compare
// the apparent strengths of the beats in each case.
// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency

  k1:k = linen:k(amp, 0.03, p3, 0.03)
  a1:a = oscili:a(k1, freq, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// CIRCULARITY in PITCH JUDGEMENT
//    p1      p2      p3     p4      p5
//inst strt dur amp ifreq
i 1    1.0  3.0 -10 1000.00
i 1    5.0  3.0 -10 1004.00
i 1    9.0  3.0 -12 1000.00
i 1    9.0  3.0 -12 1004.00
s
// CONSTANT BEAT FREQUENCY OF 4Hz
//    p1      p2      p3     p4      p5
//inst strt dur amp ifreq
i 1    1.0  3.0 -10 1000.00
i 1    5.0  3.0 -10 2004.00
i 1    9.0  3.0 -12 1000.00
i 1    9.0  3.0 -12 2004.00
s
//    p1      p2      p3     p4      p5
//inst strt dur amp ifreq
i 1    1.0  3.0 -10 1000.00
i 1    5.0  3.0 -10 1502.00
i 1    9.0  3.0 -12 1000.00
i 1    9.0  3.0 -12 1502.00
s
//    p1      p2      p3     p4      p5
//inst strt dur amp ifreq
i 1    1.0  3.0 -10 1000.00
i 1    5.0  3.0 -10 1334.67
i 1    9.0  3.0 -12 1000.00
i 1    9.0  3.0 -12 1334.67
e
</CsScore>
</CsoundSynthesizer>
