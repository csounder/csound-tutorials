<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2402.csd: A Small Room
; Hans Mikelson. From The Csound Book, chapter 24. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          zakinit   30, 30

; DISK INPUT MONO
          instr     2401

iamp      =         p4
irate     =         p5
isndin    =         p6
ioutch    =         p7

ain, ain1 diskin    isndin, irate
          zaw       ain, ioutch
          outall    ain*iamp

          endin

; SMALL ROOM REVERB
          instr     2402

idur      =         p3
iamp      =         p4
iinch     =         p5

aout41    init      0
adel01    init      0
adel11    init      0
adel21    init      0
adel22    init      0
adel23    init      0
adel41    init      0
adel42    init      0

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

; INITIALIZE
asig0     zar       iinch
aflt01    butterlp  asig0, 6000               ; PRE-FILTER
aflt02    butterbp  .5*aout41, 1600, 800      ; FEEDBACK FILTER
asum01    =         aflt01+.5*aflt02          ; INITIAL MIX

; DELAY 1
adel11    delay     asum01, .024

; DOUBLE NESTED ALLPASS
asum21    =         adel22-.25*adel21         ; FIRST INNER FEEDFORWARD
asum22    =         adel23-.30*asum21         ; SECOND INNER FEEDFORWARD
aout21    =         asum22-.15*adel11         ; OUTER FEEDFORWARD
adel21    delay     adel11+.15*aout21, .0047  ; OUTER FEEDBACK
adel22    delay     adel21+.25*asum21, .022   ; FIRST INNER FEEDBACK
adel23    delay     asum21+.30*asum22, .0083  ; SECOND INNER FEEDBACK

; SINGLE NESTED ALLPASS
asum41    =         adel42-.3*adel41          ; INNER FEEDFORWARD
aout41    =         asum41-.08*aout21         ; OUTER FEEDFORWARD
adel41    delay     aout21+.08*aout41, .036   ; OUTER FEEDBACK
adel42    delay     adel41+.3*asum41, .030    ; INNER FEEDBACK

; OUTPUT
aout      =         .6*aout41+.5*aout21

          outch     1, aout*kdclick, 2, -aout*kdclick

          endin

; CLEAR ZAK
          instr     2499
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur   amp  pitch  file            ch
i 2401  0.0   2.28  .4   1      "soundin1.aif"  1
; ins   strt  dur  amp  ch
i 2402  0.0   2.2  1.0  1
; ins   strt  dur
i 2499  0.0   4.0
</CsScore>
</CsoundSynthesizer>
