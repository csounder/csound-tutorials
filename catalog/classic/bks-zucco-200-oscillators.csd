<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-200-oscillators.csd: From One Oscillator to Two Hundred
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.24_200oscil

          seed      0                                         ; global random,genera valori diversi ad ogni play del file

          instr     1

instrument =         2
inum      =         1

loop:

iamp      random    .1, .6                                    ; valori per ampiezza

ifreq     random    100, 12000                                ; valori per frequenza

inumber   =         p4                                        ; numero di oscillatori

irate     random    .1, 20                                    ; velocitâ¡ melodia

          event_i   "i", instrument, 0, p3, iamp/(p4*.3), ifreq, irate
          loop_lt   inum, 1, inumber, loop

          endin

          instr     2                                         ; generatore di sintesi additiva

kfreq     randomh   60, p5, p6                                ; melodia random
a1        poscil    p4, kfreq, 1                              ; genera un banco di oscillatori

kpan      randomi   0, 1, 4
al, ar    pan2      a1, kpan

kenv      linseg    0, 0.02, 1, p3-0.05, 1, 0.02, 0, 0.01, 0  ; inviluppo declick
          outs ((al*kenv)*.73)*0.26, ((ar*kenv)*.73)*0.26

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

; p4 = numero di oscillatori

i 1 0 10 1
s
i 1 0 10 10
s
i 1 0 10 20
s
i 1 0 10 30
s
i 1 0 10 40
s
i 1 0 10 50
s
s
s
</CsScore>
</CsoundSynthesizer>
