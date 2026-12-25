<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-grain-rebuilt.csd: A Granulator from timout and reinit
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.1 simple_grain_midi.csd

gifn      ftgen     1, 0, 1024, 10, 1

          seed      0

          instr     1

iamp      =         1*p5/127
ifreq     =         cpsmidinn(p4)

igrainrate =         0.01             ; controller 1, .01 to 1
ktime     init      0.5               ; controller 2, 0 to 1
kdev      randomh   0, ktime, 10      ; crea variazioni ritmiche
kgrainsize init      0.055            ; controller 3, .01 to .1

play:
          timout    0, igrainrate+i(kdev), continua
          reinit    play
continua:

ktrigger  =         1                 ; zero bypassa,1 attiva
kinsnum   =         2                 ; suona lo strumento numero 2
kwhen     =         0                 ; p2,inizio dell'evento

          schedwhen ktrigger, kinsnum, kwhen, kgrainsize, iamp, ifreq

          endin

; signal generator

          instr     2

; modulazione FM
amod      poscil    1000, p5*.5, 1
a1        poscil    p4, p5+amod, 1    ; oscillatore con frequenza random

aclip     clip      a1*.5, 0, .9
; random pan
kpan      jspline   1, 1, 10
al, ar    pan2      aclip, kpan, 2

aenv      adsr      0.01, .6, .8, .1  ; inviluppo

          outs      (al*aenv)*.27, (ar*aenv)*.27

          endin
</CsInstruments>
<CsScore>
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
