<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-02e02-modern.csd: A Tone That Wanders
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Joachim Heintz

seed 0                                // each time different seed for random
gSine@global:i = ftgen(0, 0, 2^10, 10, 1) // a sine wave

instr 1
  Freq:k = randomi:k(400, 800, 1)     // random frequency
  Sig:a = poscil:a(0.2, Freq, gSine)  // sine with this frequency
  kPan:k = randomi:k(0, 1, 1)         // random panning
  aL:a, aR:a pan2 Sig, kPan           // stereo output signal
  outs aL * 4.3, aR * 4.3             // live output
  fout "live_record.wav", 18, aL, aR  // write to soundfile
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
