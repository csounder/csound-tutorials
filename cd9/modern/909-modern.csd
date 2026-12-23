<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 909-modern.csd: A Score Generator inside the Orchestra
// Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 909                                            // this instrument makes the sound
  env:k = linseg:k(0, 0.01, p4, p3 - 0.03, p4, 0.02, 0)
  index:k = expseg:k(p6, p3, 0.1)
  sig:a = foscili(env, p5, 1, 1.41, index, 1)
  outch 1, sig * sqrt(1 - p7), 2, sig * sqrt(p7)
endin

instr 910                                            // the event generator
  dens:k = expseg:k(p4, p3 * 0.6, p5, p3 * 0.4, p4)  // notes in a second
  pitmin:k = linseg:k(p6, p3, p7)                    // lowest pitch, in octaves
  range:k = linseg:k(0.2, p3 * 0.6, 3, p3 * 0.4, 0.5) // size of the cloud, in octaves
  dur:k = linseg:k(0.4, p3 * 0.6, 0.08, p3 * 0.4, 1.2)
  next:k init 0                                      // time of the next note
  now:k = timeinsts()
  if now >= next then
  kpitch:k = linrand:k(range)                        // low pitches are more likely than high ones
  wait:k = linrand:k(3 / dens)
  index:k = random:k(0.5, 6)
  kpan:k = random:k(0, 1)
  event "i", 909, 0, dur, 0.12, cpsoct(pitmin + kpitch), index, kpan
  next = now + wait
  endif
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  dens1  dens2  pit1  pit2
i 910  0     20   3      40     6     7.5
</CsScore>
</CsoundSynthesizer>
