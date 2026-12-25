<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-tibetan-bowl.csd: Tibetan Bowl from Its Modes
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.10.7_Modalsynth

gitibetan_bowl ftgen     9, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99

          opcode    Modalsynth, 0, iiiii

ifreq, idamp, instrument, inumber, itab xin

inum      =         1
iratios   =         0
loop:
iratios   =         iratios+ 1
          event_i   "i", instrument, 0, p3, ifreq, idamp, iratios-1, itab
          loop_lt   inum, 1, inumber+1, loop

          endop

; Modalsynth  ifreq,idamp,instrument,inumber,itab

          instr     1

ifreq     =         p4                         ; modal ratios
idamp     =         p5                         ; Q del risonatore
instrument =         2                         ; controlla lo strumento 2
inumber   =         p6                         ; numero di frequenze modali da generare
itab      =         p7                         ; tabella con modal ratios
          Modalsynth ifreq, idamp, instrument, inumber, itab

          endin

          instr     2                          ; generatore di risonatore

itable    table     p6, p7                     ; tabella con modal ratios
a1, a2    diskin2   "drums_loop.aif", 1, 0, 1  ; segnale in ingresso
areso     mode      a1, p4*itable, p5          ; risonatore
aout      balance   areso, a1                  ; controlla il livello tra i due segnali
          outs      (aout*.2)*.85, (aout*.2)*.85

          endin
</CsInstruments>
<CsScore>
; p4 = frequenza base
; p5 = damp
; p6 = numero di modal ratios
; p7 = tabella

i 1 0 4 250 100 7 9
s
i 1 0 4 450 10 7 9
s
i 1 0 4 150 100 7 9
s
i 1 0 4 650 50 7 9
s
</CsScore>
</CsoundSynthesizer>
