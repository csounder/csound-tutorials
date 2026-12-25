<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-filter-morph-modern.csd: Morph between Two Filters
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 6.00, 6.03, 6.05, 6.06, 6.07, 6.11, 7.00, 7.03)

// Esempio Cap.6.10_Filter_morph

ga1@global:a init 0

// step sequencer

instr 1

  function:i = 2

  rate:k = 0.5
  step:k = poscil:k(8, rate, 1)          // genera valori per indice della tabella
  kpitch:k = table:k(abs(step), function) // (abs restituisce il valore assoluto di kstep)
  a1:a = vco2(0.6, cpspch(kpitch), 0)    // oscillatore Vco sawtooth
  vincr ga1, a1                          // manda il segnale al filtro attivo
endin

instr 2

  freq:k = randomi:k(60, 10000, 2)
  reso:k = randomi:k(0.1, 0.9, 2)

  // riceve la variabile globale ga1(VCO)
  filt1:a = moogladder(ga1, freq, reso)  // filtro moog
  filt2:a = butterhp(ga1, freq)          // filtro highpass

  // mixa i due segnali
  point:k = lfo:k(1, 1)

  // con ntrpol opcode
  morph1:a = ntrpol:a(filt1, filt2, point)
  // con metodo alternativo
  morph2:a = sum:a(filt1 * point, filt2 * (1 - point))

  // seleziona uno dei metodi
  sel:k = p4
  if sel=1 then
  aout:a = morph1
  elseif sel=2 then
  aout = morph2
  endif

  outall aout * 0.37

  clear ga1                              // evita effetti di accumulo

endin
</CsInstruments>
<CsScore>
i 1 0  20
i 2 0  10 1
i 2 10 10 2
</CsScore>
</CsoundSynthesizer>
