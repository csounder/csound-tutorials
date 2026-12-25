<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-filter-morph.csd: Morph between Two Filters
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.10_Filter_morph

ga1       init      0

; step sequencer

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
afilt1    moogladder ga1, kfreq, kreso     ; filtro moog
afilt2    butterhp  ga1, kfreq             ; filtro highpass

; mixa i due segnali
kpoint    lfo       1, 1

; con ntrpol opcode
amorph1   ntrpol    afilt1, afilt2, kpoint
; con metodo alternativo
amorph2   sum       afilt1*kpoint, afilt2*(1-kpoint)

; seleziona uno dei metodi
ksel      =         p4
          if ksel = 1 then
aout      =         amorph1
          elseif ksel = 2 then
aout      =         amorph2
          endif

          outall    aout*.37

          clear     ga1                    ; evita effetti di accumulo

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 8 -2 6.00 6.03 6.05 6.06 6.07 6.11 7.00 7.03
i 1 0  20
i 2 0  10 1
i 2 10 10 2
</CsScore>
</CsoundSynthesizer>
