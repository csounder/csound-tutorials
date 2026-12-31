<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-follow2-modern.csd: Envelope Follower
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  sig:a = soundin("beats.wav")
  outs (sig * 0.85)*0.442, (sig * 0.85)*0.442
endin

instr 2                 // using follow2

  as:a = soundin("beats.wav")
  af:a = follow2(as, p4, p5)
  ar:a = rand:a(44100)  // noise
  // "beats.wav" provides amplitude for noise
  sig:a = balance(ar, af)
  outs (sig * 0.85)*0.442, (sig * 0.85)*0.442

endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2 0.001 0.01  // quick attack & deacy
i 2 5 2 0.1   0.5  // slow attack & deacy

e
</CsScore>
</CsoundSynthesizer>
