<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-fofilter-loop-modern.csd: A Formant Filter on a Loop
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "loop2.wav", 0, 0, 0)

// Esempio Cap.6.11_fofilter.csd

gk1@global:k init 0       // Play
gk2@global:k init 0       // Stop
gk3@global:k init 0       // Exit

// flbox value for FLslider

gfreq@global:k init 1000  // filter freq, 100 to 5000
gris@global:k init 0      // attack, 0 to .01
gdec@global:k init 0.1    // decay, 0.01 to .05

instr 1

  a1:a = flooper2(0.1, 1, 0, 2, 0.005, 1)
  filt:a = fofilter(a1, gfreq, gris, gdec)
  outall filt * 0.56

endin

instr 2
  exitnow
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
