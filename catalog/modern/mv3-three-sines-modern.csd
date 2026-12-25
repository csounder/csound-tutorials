<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-three-sines-modern.csd: The Sum of Three Oscillators
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // una sola fondamentale
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 1)  // fondamentale + seconda armonica
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, 0, 1)  // fondamentale + terza armonica

// Esempio Cap2.2

instr 1

  a1:a = poscil:a(1, 220, 1)   // variabile a1 con frequenza 220 e funzione 1
  a2:a = poscil:a(1, 440, 2)   // variabile a2 con frequenza 440 e funzione 2
  a3:a = poscil:a(1, 880, 3)   // variabile a3 con frequenza 880 e funzione 3
  somma:a = sum:a(a1, a2, a3)  // variabile asomma in cui sommiamo a1,a2,a3

  outall somma * 0.3           // uscita audio mono della variabile asomma

endin
</CsInstruments>
<CsScore>
i 1 0 4  // instr 1 con attacco immediato e durata di 4 secondi
i 1 5 4  // attacco al quinto secondo e durata di 4 secondi
</CsScore>
</CsoundSynthesizer>
