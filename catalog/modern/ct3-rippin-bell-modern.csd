<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-rippin-bell-modern.csd: Risset Bell for the Keyboard
// Greg Rippin. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)  // sinewave
Tab8@global:i = ftgen(8, 0, 512, 5, 1, 512, .00097)  // envelope from Risset's bell instrument

// Greg Rippin
// nyu
// 3/24/01

instr 1                                                   // based on Risset bell instrument
  dur:i = 3
  amp:i = 20000 * p5 / 127
  frq:i = cpsmidinn(p4)
  kpan:k init 0.496063                                    // controller 16, 0 to 1
  lfoc:k = linseg:k(0, dur * 0.25, 0, dur * 0.25, amp * 0.002, dur * 0.5, amp * 0.001) // lfo delay control
  lfot:k = oscil:k(lfoc, 6, 3)                            // tremelo lfo
  lfov:k = oscil:k(lfoc * 0.1, frq * 0.01, 3)             // vibrato lfo
  env:k = oscil:k(amp, 1 / dur, 8)
  midenv:k = linenr:k(1, 0.01, 3, 1)
  sig:a = oscil:a((env * midenv) + lfot, frq + lfov, 3)
  outl:a = sig * kpan
  outr:a = sig * (1 - kpan)
  outs outl / 32768, outr / 32768
endin
</CsInstruments>
<CsScore>
// Greg Rippin
// NYU
// 3/20/01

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
