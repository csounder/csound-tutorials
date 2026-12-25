<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-bellreverb.csd: Bell Reverb
; Brandon Bell. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; BellReverb
; Adapted by
; Brandon Bell
; 6/17/12

gkfb      init      0.4                      ; kfb
gkfco     init      17000                    ; kfco
gktype    init      0                        ; type
gkwet     init      0.4                      ; k Wet
          seed      0
          instr     1999                     ; the end
          event_i   "e", 0, 30
          endin

          instr     10

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 1, 0, 31536000
          endif

          endin

          instr     1
ainL      diskin2   "fox.wav", 1, 0, 1       ; the live input
ainR      =         ainL
ains      =         ainL + ainR

kfb       port      gkfb, .01
kfco      port      gkfco, .01

kwet      port      gkwet, .01

; denorm ainL, ainR

          if (gktype == 0) then
aleft, aright reverbsc  ainL, ainR, kfb, kfco, sr, 0.5, 1
; fblvl should be 0to1, fco should be 0to22500,

          elseif (gktype == 1) then

aout91    init      0
adel01    init      0
adel11    init      0
adel51    init      0
adel52    init      0
adel91    init      0
adel92    init      0
adel93    init      0

; INITIALIZE
asig0     =         ains
aflt01    butterlp  asig0, kfco              ; PRE-FILTER
aflt02    butterbp  .5*aout91, 1000, 500     ; FEED-BACK FILTER
asum01    =         aflt01+.5*aflt02         ; INITIAL MIX

; ALL-PASS 1
asub01    =         adel01-.3*asum01         ; FEEDFORWARD
adel01    delay     asum01+.3*asub01, .008   ; FEEDBACK

; ALL-PASS 2
asub11    =         adel11-.3*asub01         ; FEEDFORWARD
adel11    delay     asub01+.3*asub11, .012   ; FEEDBACK

adel21    delay     asub11, .004             ; DELAY 1
adel41    delay     adel21, .017             ; DELAY 2

; SINGLE NESTED ALL-PASS
asum51    =         adel52-.25*adel51        ; INNER FEEDFORWARD
aout51    =         asum51-.5*adel41         ; OUTER FEEDFORWARD
adel51    delay     adel41+.5*aout51, .025   ; OUTER FEEDBACK
adel52    delay     adel51+.25*asum51, .062  ; INNER FEEDBACK

adel61    delay     aout51, .031             ; DELAY 3
adel81    delay     adel61, .003             ; DELAY 4

; DOUBLE NESTED ALL-PASS
asum91    =         adel92-.25*adel91        ; FIRST INNER FEEDFORWARD
asum92    =         adel93-.25*asum91        ; SECOND INNER FEEDFORWARD
aout91    =         asum92-.5*adel81         ; OUTER FEEDFORWARD
adel91    delay     adel81+.5*aout91, .120   ; OUTER FEEDBACK
adel92    delay     adel91+.25*asum91, .076  ; FIRST INNER FEEDBACK
adel93    delay     asum91+.25*asum92, .030  ; SECOND INNER FEEDBACK

aleft     =         .3*(.8*aout91+.8*adel61*(kfb)+1.5*adel21) ; COMBINE OUTPUTS
aright    =         .3*(.8*aout91+.8*adel61*(kfb)+1.5*adel21) ; COMBINE OUTPUTS

          endif

aoutL     ntrpol    ainL, aleft, kwet
aoutR     ntrpol    ainR, aright, kwet
          outs      aoutL, aoutR

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
