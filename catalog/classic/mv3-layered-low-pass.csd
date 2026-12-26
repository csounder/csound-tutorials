<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-layered-low-pass.csd: Stack the Low-Pass
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.7_Lowpass filter

gk1       init      0                         ; Play
gk2       init      0                         ; Stop
gk4       init      0                         ; Exit

gkfreq    init      2000                      ; Frequency, 100 to 20000
gklayer   init      4                         ; Layer stack, 1 to 20

; valori iniziali

; rumore bianco filtrato da low pass filter
          instr     1

; ksel controlla il valore di gklayer,quando quest'ultimo assume un nuovo valore
; viene riavviato il processo
ksel      changed   gklayer
          if ksel = 1 then
          reinit    play
          endif

play:

aout      rand      .6                        ; rumore bianco
afilt     tonex     aout, gkfreq, i(gklayer)  ; banco di filtri
          outall    afilt*3.1

          endin

; exit
          instr     2
          exitnow
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
