<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-ring-mod-knobs-modern.csd: Ring Modulation with Three Knobs
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.7.1_Ring modulation

gk1@global:k init 0       // Play
gk2@global:k init 0       // Stop
gk3@global:k init 0       // Exit

// flbox value for FLslider

gamp@global:k init 0.1    // Amplitude, 0 to .6
gfreq1@global:k init 10   // freq modulation, 1 to 1000
gfreq2@global:k init 440  // freq port, 20 to 2000

instr 1

  amp:k = portk(gamp, 0.01) // elimina rumore durante la transizione
  mod:a = poscil:a(amp, gfreq1, 1)
  aport:a = poscil:a(mod, gfreq2, 1)
  outall aport * 8.5

endin

instr 2
  exitnow
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
