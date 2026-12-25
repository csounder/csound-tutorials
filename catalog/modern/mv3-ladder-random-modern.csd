<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-ladder-random-modern.csd: Random Notes through a Moog Ladder
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.6.10_Moogladder

gk1@global:k init 0              // Play
gk2@global:k init 0              // Stop
gk3@global:k init 0              // Exit

// flbox value for FLslider

gfreq@global:k init 10000        // Moog filter freq, 20 to 20000
greso@global:k init 0.5          // Resonance, .1 to .95
gamp@global:k init 0.1           // Amplitude, 0 to 1

instr 1

  k1:k = randomh:k(60, 1000, 6)  // genera melodia random
  a1:a = vco2(gamp, k1, 0)       // oscillatore Vco sawtooth
  filt:a = moogladder(a1, gfreq, greso) // filtro moog
  outall filt * 15

endin

instr 2
  exitnow
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
