<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-loscil-chance.csd: A Sample at Random Speeds
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.8.0_loscil

gasig1    init      0                   ; inizializzo le variabili globali
gasig2    init      0

          instr     1

iamp      =         p4
kpitch    poscil    p5, p6, 5           ; varia la velocitâ¡ di lettura
ifn       =         1
; vibrato
kaverageamp =         4
kaveragefreq =         kpitch
kvib      vibr      kaverageamp, kaveragefreq, 5
; lettura samples
a1, a2    loscil    iamp, kpitch+kvib, ifn, p7

; bandpass filter
kcutoff   randomi   100, 14000, 10      ; curva random per filtro
kband     =         1000                ; larghezza di banda
afilt1    butterbp  a1, kcutoff, kband  ; filtro passabanda
afilt2    butterbp  a2, kcutoff, kband
aout1     balance   afilt1, a1          ; bilanciamento audio dei due segnali
aout2     balance   afilt2, a2
; uscita
kenv      linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0
          outs      (aout1*kenv)*.4, (aout1*kenv)*.4
          vincr     gasig1, aout1*kenv  ; assegno la variabile a1 alla variabile globale
          vincr     gasig2, aout1*kenv

          endin

          instr     2                   ; reverb
; prende in ingresso le variabili globali
aL, aR    freeverb  gasig1, gasig2, .9, 0.35, sr, 0
          outs      aL*.4, aR*.4
          clear     gasig1, gasig2      ; azzera la memoria per evitare accumulo

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "loop1.wav" 0 0 0
f 2 0 0 1 "loop2.wav" 0 0 0
f 5 0 4096 10 1
i 2 0 9
i 1 0 1 1 .1 1  1
i 1 1 2 1 .2 .5 2
i 1 3 1 1 .3 .4 1
i 1 4 2 1 .4 .3 2
</CsScore>
</CsoundSynthesizer>
