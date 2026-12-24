<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scrape.csd: Scrape
; Damián Keller and Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaL       init      0
gaR       init      0

          alwayson  "verb"

; Damian Keller. June 1997. Modified by dB
; Scraping. Gaussian noise is shaped by a sine function.
          instr     1999                    ; the end
          event_i   "e", 0, 40
          endin

          instr     1

kamp      =         rnd(p4)                 ; OVERALL AMPLITUDE.
idur      =         p3                      ; DURATION
; CONTROL
kramp     linseg    1, rnd(idur), 0         ; INTENSITY.
krate     linseg    rnd(18), idur, rnd(.2)  ; RATE OF SCRAPING
; SOURCE: GAUSSIAN NOISE.
a1        gauss     rnd(kramp)
; WINDOWED WITH SINE.
a2        oscili    1, krate, 1
a3        =         a1 * a2 * kamp
kpan      lfo       1, rnd(12)
aL, aR    pan2      a3, kpan
          outs      aL/32768, aR/32768

gaL       +=        aL * rnd(.5)
gaR       +=        aR * rnd(.5)
          endin

          instr     verb
          denorm    gaL, gaR
arL, arR  reverbsc  gaL, gaR, .93, sr/2
          outs      arL/32768, arR/32768
          clear     gaL, gaR
          endin
</CsInstruments>
<CsScore>
i 1999 0 40  ; stops after 40 seconds
; sine weights control spectral regions.
f 1 0 513 10 1
;   st dur amp
i 1 0  10  30000
i 1 3  1   0
</CsScore>
</CsoundSynthesizer>
