<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-symphonyhall-modern.csd: Symphony Hall
// Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;;;;;                   symphony hall reverb processor
// ;;;;;                                           BY
// ;;;;                                    robert walen
// ;;;;;                              based on data from
// ;;;;   james a. moorerõs Òabout this reverberation businessó

instr 1

  sig:a = soundin("oboe.aif")

  lpass1:a = alpass(sig, (p5 * 1.02), 0.0199)
  lpass2:a = alpass(lpass1 * p6, (p5 * 0.909), 0.0354)
  lpass3:a = alpass(lpass2 * p6, (p5 * 0.877), 0.0389)
  lpass4:a = alpass(lpass3 * p6, (p5 * 0.768), 0.0414)
  lpass5:a = alpass(lpass4 * p6, (p5 * 0.643), 0.0699)
  lpass6:a = alpass(lpass5 * p6, (p5 * 0.531), 0.0796)

  outs (lpass6) * 5, (sig) * 5

endin
</CsInstruments>
<CsScore>
// SYMPHONY HALL REVERB PROCESSOR
// BY
// ROBERT WALEN
// BASED ON DATA FROM
// James a. moorerõs òabout this reverberation businessó

// INSTRUCTIONS
// This processor reads sound files named soundin.##(ex: soundin.9)
// The resulting sound file will be a stereo file with one
// Channel of the original unprocessed sound and another channel of
// Reverb processed sound. the idea is to find a proper mix between
// The two channels using an external mixing device (analog or digital).
// The reason this processor does not mix the two channels is to prevent
// Having to reprocess a sound because the mix is incorrect. be sure
// To set the file length (p3) long enough to accomodate the original
// Sound file length with the added reverb time.
// ;;   P1     P2   P3    P4        P5
// INST. STRT. LEN. SND# RVBTIM

i 1 .5 6 10 2.6 .9
e
</CsScore>
</CsoundSynthesizer>
