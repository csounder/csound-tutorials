<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-bell-in-the-mist-modern.csd: Bells and Grains, 2001
// Greg Rippin. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)  // sinewave
Tab7@global:i = ftgen(7, 0, 4097, 20, 2, 1)  // grain window
Tab8@global:i = ftgen(8, 0, 512, 5, 1, 512, .00097)  // envelope from Risset's bell instrument
Tab9@global:i = ftgen(9, 0, 1024, 19, .5, .5, 270, .5)  // sigmoid for fof grain envelopes

// Greg Rippin
// nyu
// 3/20/01

// dedicated reverb for bell instrument (4)
grvbl@global:a init 0
grvbr@global:a init 0

instr 4                                        // based on Risset bell instrument
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  ipan:i = p6
  lfoc:k = linseg:k(0, dur * 0.25, 0, dur * 0.25, amp * 0.002, dur * 0.5, amp * 0.001) // lfo delay control
  lfot:k = oscil:k(lfoc, 6, 3)                 // tremelo lfo
  lfov:k = oscil:k(lfoc * 0.1, frq * 0.01, 3)  // vibrato lfo
  env:k = oscil:k(amp, 1 / dur, 8)
  sig:a = oscil:a(env + lfot, frq + lfov, 3)
  outl:a = sig * ipan
  outr:a = sig * (1 - ipan)
  outs outl / 32768, outr / 32768
  grvbl = grvbl + (0.1 * outl)
  grvbr = grvbr + (0.1 * outr)
endin

instr 5                                        // drone
  dur:i = p3
  amp:i = p4
  ifrq:i = p5
  grndur:i = 0.1
  env:k = oscil:k(1, 1 / dur, 7)
  kfrq:k = linseg:k(ifrq, dur / 3, ifrq, dur / 6, 1.1 * ifrq, dur / 6, ifrq, dur / 3, ifrq)
  // left channel
  grainl:a = grain(amp * env, kfrq, 2000 * env, 1000, 40 * env, grndur, 3, 7, grndur * 2)
  noisel:a = rand:a(2 * amp * env)
  filtl:a = butterbp(noisel, kfrq, 200)
  ddl:a = (grainl + filtl)
  // right channel
  grainr:a = grain(amp * env, kfrq * 1.01, 2000 * env, 1000, 40 * env, grndur, 3, 7, grndur * 2)
  noiser:a = rand:a(amp * env)
  filtr:a = butterbp(noiser, kfrq, 200)
  ddr:a = (grainr + filtr)
  outs ddl / 32768, ddr / 32768
endin

instr 6                                        // wash
  dur:i = p3
  amp:i = p4
  ifrq:i = cpspch(p5)
  env:k = expseg:k(0.001, 0.2 * dur, 1, 0.05 * dur, 1, 0.75 * dur, 0.001)
  oct:k = linseg:k(0, dur * 0.1, 0, dur * 0.8, 6, dur * 0.1, 6)
  kfrq:k = expseg:k(0.9 * ifrq, 0.1 * dur, ifrq, 0.8 * dur, ifrq, 0.1 * dur, 0.8 * ifrq)
  kpan:k = line:k(0, dur, 1)
  ain:a = fof(15000 * env, 100, kfrq, oct, 20, 0.01, 0.02, 0.007, 5, 3, 9, dur)
  filt:a = butterlp(ain, ifrq * 0.85)
  outs (filt * kpan) / 32768, (filt * (1 - kpan)) / 32768
endin

instr 99                                       // dedicated verb for bell
  rvbl:a = reverb(grvbl, 3)
  rvbr:a = reverb(grvbr, 3.1)
  outs rvbl / 32768, rvbr / 32768
  grvbl = 0
  grvbr = 0
endin
</CsInstruments>
<CsScore>
// Greg Rippin
// NYU
// 3/20/01

// dedicated reverb for bell
// start dur
i 99 0 40

//drone start dur amp frq
i 5     0     40  5   100

// l bell start  dur  amp  frq pan
i 4 15 10 15000 7.02 .5
i . 19 10 .     .    .
i . 23 10 .     .    .
i . 27 10 .     .    .
i . 31 10 .     .    .
i . 35 10 .     .    .
i . 39 1  .     .    .

//wash start dur amp  frq
i 6    24    8   8000 7.08
i .    28.5  5   .    7.093
i .    29.5  5   .    7.06
i .    30    5   .    8.06
i .    37    8   .    7.08

// bell   start  dur  amp  frq pan beat voice
</CsScore>
</CsoundSynthesizer>
