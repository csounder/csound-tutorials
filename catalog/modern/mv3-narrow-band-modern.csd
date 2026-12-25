<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-narrow-band-modern.csd: A Whistle out of Noise
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.6.8_Bandpass filter

gk1@global:k init 0       // Play
gk2@global:k init 0       // Stop
gk3@global:k init 0       // Exit

// flbox value for FLslider

gfreq@global:k init 4000  // filter freq, 100 to 20000
gband@global:k init 10    // bandpass, 1 to 400

// valori iniziali

// rumore bianco filtrato
instr 1

  a1:a = rand:a(1)
  filt:a = butterbp(a1, gfreq, gband)
  outall filt * 17

endin

instr 2
  exitnow
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
