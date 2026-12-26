<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-crazy-pluck.csd: Crazy Pluck
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

          instr     1

giamp     ampmidi   1                           ; controllo midi
gifreq    cpsmidi

instrument =         10                         ; strumento da controllare
inum      =         1                           ; per attivare la sezione loop
idelay    =         0
inumber   =         10                          ; Event number, 1 to 50
idur      =         2                           ; durata evento
iratio    =         1                           ; Ratio, 1 to 1.2
itime     =         .1                          ; Time, 0.001 to 0.1
irndtime  =         0                           ; Random, 0.001 to 0.1

loop:                                           ; inizia la sezione da reiterare

gifreq    =         gifreq*iratio               ; pitch controllato da slider 1
idelay    =         idelay+itime+rnd(irndtime)  ; delay controllato da slider 2 e 3

          event_i   "i", instrument, idelay, idur, giamp, gifreq, abs(inumber)

          loop_le   inum, 1, abs(inumber), loop ; ripete il processo per 20 istanze (inumber)

          endin

          instr     10

a1        pluck     (p4*1-p6)/p6, p5, p5, 0, 1

aout      clip      a1, 0, .9

kenv      adsr      0.01, .5, .2, .1            ; inviluppo

          outs      (aout*kenv)*.18, (aout*kenv)*.18

          endin
</CsInstruments>
<CsScore>
; i1 0 36000

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
