<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-sequencer-modern.csd: Step Sequencer with a Moog Filter
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 6.00, 6.03, 6.05, 6.06, 6.07, 6.11, 7.00, 7.03)

// Esempio Cap.6.10_Moogladder(nogui)

ga1@global:a init 0

turnon 1                                // attiva gli strumenti per un tempo indefinito
turnon 2

// step sequencer
instr 1999                              // the end
  event_i "e", 0, 30
endin

instr 1

  function:i = 2

  rate:k = 0.5
  step:k = poscil:k(8, rate, 1)         // genera valori per indice della tabella
  kpitch:k = table:k(abs(step), function) // (abs restituisce il valore assoluto di kstep)
  a1:a = vco2(0.6, cpspch(kpitch), 0)   // oscillatore Vco sawtooth
  vincr ga1, a1                         // manda il segnale al filtro attivo
endin

instr 2

  freq:k = randomi:k(60, 10000, 2)
  reso:k = randomi:k(0.1, 0.9, 2)

  // riceve la variabile globale ga1(VCO)
  filt:a = moogladder(ga1, freq, reso)  // filtro moog

  outall filt

  clear ga1                             // evita effetti di accumulo
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
