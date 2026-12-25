<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-syncloop.csd: Synchronous Grain Loop
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasig1    init      0
gasig2    init      0

gihanning ftgen     0, 0, 8192, -20, 2  ; Hanning

          instr     1                   ; syncloop

ienv      =         2

kfreq     =         p6                  ; density grain (1 a 100)
kpitch    =         p5                  ; grain pitch(negative =backwards)
kgrsize   =         p7                  ; grain size

ifun1     =         100                 ; file audio in tabella
ifun2     =         gihanning           ; inviluppo grano
iolaps    =         10                  ; numero di sovrapposizioni

kstart    =         p8
kend      =         p9

kamp      poscil    ampdb(p4), 1/p3, ienv

ips       =         1/iolaps
istr      random    -0.5, 0.5

aout      syncloop  kamp, kfreq, kpitch, kgrsize, ips*istr, kstart, kend, ifun1, ifun2, iolaps

aclip     clip      aout, 0, ampdb(90)

ipan      random    0, 1
aL, aR    pan2      aclip, ipan

          outs      aL/15604, aR/15604

          vincr     gasig1, aL
          vincr     gasig2, aR

          endin

          instr     2                   ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

          outs      aL/15604, aR/15604

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 -20 2
f 100 0 0 1 "fox.wav" 0 0 1
i 1 0  5  80 1   20 0.08 0   0.5
i 1 3  5  80 0.7 40 0.06 0.4 0.9
i 1 6  5  80 1.5 12 0.12 0.8 1.2
i 1 9  5  80 -1  60 0.05 0.2 1.4
i 1 12 5  80 0.5 25 0.1  1   1.5
i 1 15 5  80 2   80 0.03 0   2
i 2 0  24
e
</CsScore>
</CsoundSynthesizer>
