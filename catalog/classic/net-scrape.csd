<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-scrape.csd: Scraping the Floor
; Damián Keller. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; orchestra ; Scrape.orc
; Damian Keller. June 1997.
; Scraping floors. Gaussian noise is shaped by a sine function.

          instr     1
kamp      =         p4           ; OVERALL AMPLITUDE.
idur      =         p3           ; DURATION
; CONTROL
kramp     linseg    1, idur, 0   ; INTENSITY.
krate     linseg    2, idur, .2  ; RATE OF SCRAPING

; SOURCE: GAUSSIAN NOISE.
a1        gauss     kramp

; WINDOWED WITH SINE.
a2        oscili    1, krate, 1
a3        =         a1 * a2 * kamp
          outall    a3
          endin
</CsInstruments>
<CsScore>
; score
; Scrape.sco

; sine weights control spectral regions.
f 1 0 513 10 1

;   st dur amp
i 1 0  10  .916
</CsScore>
</CsoundSynthesizer>
