<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-compress-modern.csd: Compressor
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                                   // uncompressed signal

  sig:a = diskin2:a("beats.wav", 1, 0, 1)
  outs sig * 0.85, sig * 0.85
endin

instr 2                                                   // compressed signal.
  // Use the "beats.wav" audio file and a mic
  avoice:a = diskin2:a("fox.wav", 1, 0, 1)                // the live input
  sig:a = diskin2:a("beats.wav", 1, 0, 1)

  // duck the audio signal "beats.wav" with your voice.
  thresh:k = 0
  loknee:k = 40
  hiknee:k = 60
  ratio:k = 3
  att:k = 0.1
  rel:k = 0.5
  look:i = 0.02
  sig = compress(sig, avoice, thresh, loknee, hiknee, ratio, att, rel, look) // voice-activated compressor
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 5

i 2 6 21

e
</CsScore>
</CsoundSynthesizer>
