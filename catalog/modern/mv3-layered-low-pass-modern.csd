<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-layered-low-pass-modern.csd: Stack the Low-Pass
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.6.7_Lowpass filter

gk1@global:k init 0       // Play
gk2@global:k init 0       // Stop
gk4@global:k init 0       // Exit

gfreq@global:k init 2000  // Frequency, 100 to 20000
glayer@global:k init 4    // Layer stack, 1 to 20

// valori iniziali

// rumore bianco filtrato da low pass filter
instr 1

  // ksel controlla il valore di gklayer,quando quest'ultimo assume un nuovo valore
  // viene riavviato il processo
  sel:k = changed(glayer)
  if sel=1 then
  reinit play
  endif

play:

  aout:a = rand:a(0.6)    // rumore bianco
  filt:a = tonex(aout, gfreq, i(glayer)) // banco di filtri
  outall filt * 3.1

endin

// exit
instr 2
  exitnow
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
