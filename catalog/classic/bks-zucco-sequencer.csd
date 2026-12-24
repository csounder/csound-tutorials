<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-sequencer.csd: Step Sequencer with a Moog Filter
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.10_Moogladder(nogui)

ga1       init      0

          turnon    1                      ; attiva gli strumenti per un tempo indefinito
          turnon    2

; step sequencer
          instr     1999                   ; the end
          event_i   "e", 0, 30
          endin

          instr     1

ifunction =         2

krate     =         .5
kstep     poscil    8, krate, 1            ; genera valori per indice della tabella
kpitch    table     abs(kstep), ifunction  ; (abs restituisce il valore assoluto di kstep)
a1        vco2      .6, cpspch(kpitch), 0  ; oscillatore Vco sawtooth
          vincr     ga1, a1                ; manda il segnale al filtro attivo
          endin

          instr     2

kfreq     randomi   60, 10000, 2
kreso     randomi   .1, .9, 2

; riceve la variabile globale ga1(VCO)
afilt     moogladder ga1, kfreq, kreso     ; filtro moog

          outall    afilt

          clear     ga1                    ; evita effetti di accumulo
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 0 4096 10 1
f 2 0 8 -2 6.00 6.03 6.05 6.06 6.07 6.11 7.00 7.03
</CsScore>
</CsoundSynthesizer>
