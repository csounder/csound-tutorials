<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-antosca-stretch-drum-modern.csd: Stretch Drum
// Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// stretch drum.orc

grvbsig@global:a init 0              // global audio reverb signal initialization

instr 50                             // stretch drum

  sig:a = pluck(0.183, 100, 30, 0, 4, 0.5, 4) // Karplus-Strong drum algorithm
  outs sig, sig                      // left & right output of direct audio
  grvbsig = grvbsig + sig            // add audio to audio receiver prior to pan
endin

instr 99                             // global reverb instrument

  rvbtime:i = p4                     // seconds for signal to decay 60 dB

  sig2:a = reverb(grvbsig, rvbtime)  // put global sig into reverb
  outs1 sig2                         // output reverb signal left
  outs2 sig2                         // output reverb signal right
  grvbsig = 0                        // reinitialize
endin
</CsInstruments>
<CsScore>
// STRETCH DRUM.SCO

// f1 0 1024 10 1 ;sine wave

// p1 p2 p3 p4
//instr strt dur rvbtime
i 99    0    16  6

i 50 0 10
</CsScore>
</CsoundSynthesizer>
