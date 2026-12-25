<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-clarinet-cook.csd: Clarinet after Perry Cook
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gifsin    ftgen     0, 0, 1024, 10, 1
gifclarinetreed ftgen     0, 0, 256, 7, 1, 80, 1, 156, -1, 40, -1

; Clarinet Instrument based on Perry Cook's Clarinet

          instr     4

ilvl      =         0.2

kfcojitter jitter    0.001, 0.2, 5
kpressjitter jitter    0.17, 0.2, 5
kvibcpsjitter jitter    0.2, 0.2, 5
kvibampjitter jitter    0.03, 0.2, 5

areedbell init      0
icps      =         p4 * 2

ifco      =         1000
kfco      =         ifco + (ifco * kfcojitter)

ibore     =         1/icps-15/sr

ipress1   random    1.3, 2
ipress2   random    1.3, 2

; I got the envelope from Perry Cooke's Clarinet.
kenv1     linseg    0, .005, .55 + .3*ipress1, p3 - .015, .55 + .3*ipress2, .01, 0
kenvibr   linseg    0, 0.1, 0, 0.9, 1, p3-1, 1  ; Vibrato envelope

; Supposedly has something to do with reed stiffness?
kemboff   =         0.2

; Breath Pressure
kvibamp   =         0.1 * kenvibr + kvibampjitter
kvibcps   =         5 + kvibcpsjitter
avibr     oscil     kvibamp, kvibcps, gifsin
apressm   =         kenv1 + avibr + kpressjitter

; Reflection filter from the bell is lowpass.
arefilt   tone      areedbell, ifco

; The delay from bell to reed.
abellreed delay     arefilt, ibore

; Back pressure and reed table look up.
asum2     =         - apressm - 0.95 * arefilt - kemboff
areedtab  tablei    asum2 * 0.25 + 0.34, gifclarinetreed, 1, 0.5
amult1    =         asum2 * areedtab

; Forward Pressure
asum1     =         apressm + amult1

areedbell delay     asum1, ibore

aofilt    atone     areedbell, ifco

atesttone oscili    0.2, p4 * 2

atot      =         aofilt * ilvl + atesttone
          outs      atot, atot

ifftsize  =         1024
iwtype    =         1                           ; cleaner with hanning window
fsig      pvsanal   aofilt, ifftsize, ifftsize/4, ifftsize, iwtype
kfr, kamp pvspitch  fsig, 0.01

          endin
</CsInstruments>
<CsScore>
t 0 400

; Clarinet
;    Start  Dur    Amp      Pitch   Press  Filter
; (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 0 16 130.813  ; 129-131
i 4 + 4  138.595
i 4 . 2  155.564
i 4 . 2  164.819
i 4 . 2  174.609
i 4 . 2  311.127
i 4 . 4  130.813
i 4 + 32 261.626  ; 259 - 262
i 4 + 16 261.626
i 4 + 4  277.190
i 4 . 2  311.127
i 4 . 2  329.637
i 4 . 2  349.218
i 4 . 2  622.254
i 4 . 4  261.626
i 4 + 32 523.251  ; 516 - 521
i 4 + 16 523.251
i 4 + 4  554.38
i 4 . 2  622.254
i 4 . 2  659.274
i 4 . 2  698.436
i 4 . 2  1244.508
i 4 . 4  523.251
i 4 + 32 1046.502  ; 1051-1056
</CsScore>
</CsoundSynthesizer>
