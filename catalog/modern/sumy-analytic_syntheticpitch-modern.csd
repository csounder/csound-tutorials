<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-analytic_syntheticpitch-modern.csd: One Pitch Down or Up?
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// analytic vs. synthetic pitch
// our auditory system has the ability to listen to complex sounds in different modes. when we listen
// "analytically", we hear the different frequency components separately; when we listen "synthetically"
// or holistically, we focus on the whole sound and pay little attention to its components.
// in this demonstration, which was originally described by smoorenburg (1970), a two-tone complex of
// 800 and 1000HZ is followed by one of 750 and 1000HZ. if you listen analytically, you will hear one
// partial go down on pitch; if you listen synthetically you will hear the pitch of the missing funda
// mental go up in pitch (a major third, from 200 to 250HZ.)

// header

instr 1

  amp:i = ampdb(p4)                      // p4 = amplitude in db
  freq:i = p5                            // p5 = frequency

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  a1:a = oscili:a(k1, freq, 1)
  outs a1 / 32768, a1 / 32768
endin

instr 2

  amp:i = ampdb(p4)

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  anoise:a = randi:a(k1, 0.998 * 10010)  // noise with a bandwidth from 20 - 20khz
  a1:a = oscil:a(anoise, anoise, 1)
  outs a1 / 32768, a1 / 32768
endin
</CsInstruments>
<CsScore>
// ANALYTIC VS. SYNTHETIC PITCH

//    p1      p2      p3     p4      p5
//inst strt dur  amp ifreq
i 2    0    16.0 74
i 1    3    .5   76  800
i 1    3    .5   76  1000
i 1    4    .5   76  750
i 1    4    .5   76  1000
i 1    6    .5   76  800
i 1    6    .5   76  1000
i 1    7    .5   76  750
i 1    7    .5   76  1000
i 1    9    .5   76  800
i 1    9    .5   76  1000
i 1    10   .5   76  750
i 1    10   .5   76  1000
i 1    12   .5   76  800
i 1    12   .5   76  1000
i 1    13   .5   76  750
i 1    13   .5   76  1000
e
</CsScore>
</CsoundSynthesizer>
