<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2403.csd: A Medium Room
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

; MEDIUM ROOM REVERB
          instr     2403

idur      =         p3
iamp      =         p4
iinch     =         p5

adel71    init      0
adel11    init      0
adel12    init      0
adel13    init      0
adel31    init      0
adel61    init      0
adel62    init      0

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

; INITIALIZE
asig0     zar       iinch
aflt01    butterlp  asig0, 6000               ; PRE-FILTER
aflt02    butterbp  .4*adel71, 1000, 500      ; FEEDBACK FILTER
asum01    =         aflt01+.5*aflt02          ; INITIAL MIX

; DOUBLE NESTED ALLPASS
asum11    =         adel12-.35*adel11         ; FIRST INNER FEEDFORWARD
asum12    =         adel13-.45*asum11         ; SECOND INNER FEEDFORWARD
aout11    =         asum12-.25*asum01         ; OUTER FEEDFORWARD
adel11    delay     asum01+.25*aout11, .0047  ; OUTER FEEDBACK
adel12    delay     adel11+.35*asum11, .0083  ; FIRST INNER FEEDBACK
adel13    delay     asum11+.45*asum12, .022   ; SECOND INNER FEEDBACK

adel21    delay     aout11, .005              ; DELAY 1

; ALLPASS 1
asub31    =         adel31-.45*adel21         ; FEEDFORWARD
adel31    delay     adel21+.45*asub31, .030   ; FEEDBACK

adel41    delay     asub31, .067              ; DELAY 2
adel51    delay     .4*adel41, .015           ; DELAY 3
aout51    =         aflt01+adel41

; SINGLE NESTED ALLPASS
asum61    =         adel62-.35*adel61         ; INNER FEEDFORWARD
aout61    =         asum61-.25*aout51         ; OUTER FEEDFORWARD
adel61    delay     aout51+.25*aout61, .0292  ; OUTER FEEDBACK
adel62    delay     adel61+.35*asum61, .0098  ; INNER FEEDBACK

aout      =         .5*aout11+.5*adel41+.5*aout61 ; COMBINE OUTPUTS

adel71    delay     aout61, .108              ; DELAY 4

          outch     1, aout*kdclick, 2, -aout*kdclick ; FINAL OUTPUT

          endin

; CLEAR ZAK
          instr     2499
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur   amp  pitch  file            ch
i 2401  0.0   2.28  .6   1      "soundin1.aif"  1
; ins   strt  dur  amp  ch
i 2403  0.0   2.5  1.0  1
; ins   strt  dur
i 2499  0.0   4.0
</CsScore>
</CsoundSynthesizer>
