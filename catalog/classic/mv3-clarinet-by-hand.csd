<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-clarinet-by-hand.csd: A Clarinet Built by Hand
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1                 ; WAVEGUIDE CLARINET

; INIT SECTION

ipitch    =         cpsmidinn(p4)
idamp     =         1000              ; DETERMINES BRIGHTNESS OF CLARINET
ipmax     =         10                ; MAX MOUTH PRESSURE
ivol      =         .0305             ; BRING TO AUDIBLE LEVEL FACTOR
apbp      init      0                 ; INIT THE RETURNING PRESSURE WAVE

; CONTROL SECTION

apm       linseg    0, p3/2, ipmax, p3/2, 0

am        =         .01               ; EMBROCHURE/REED STIFFNESS FACTOR

krand     rand      1                 ; RANDOM ELEMENT
krand     port      krand, 1/kr
apm       =         apm - (krand * ipmax)/10

kvs       line      0, p3, 1          ; SIMPLE TIME VARYING VIBRATO
kpitch    oscil     kvs*50, kvs*5, 3
kpitch    =         ipitch - kpitch + krand * 50
agrowl    oscil     apm, 100, 4       ; GROWLING
apm       =         apm + agrowl

; WAVEGUIDE STARTS HERE

; THE UGLY VARIABLE NAMES MEAN:

; apdp:         CLOSED REED PRESSURE DROP
; apbp, apbm:   TRAVELING PRESSURE WAVES
; atr:          REED RESPONCE TO PRESSURE
; abell:        PRESSURE WAVE AT BELL
; arefl:        REFLECTED PRESSURE WAVE AT BELL
; aout:         OUTPUT FROM BELL

apdp      =         2*apbp - apm
atr       =         1 - am*(apdp - ipmax)
; atr           reed      apdp, ipmax, am     ;My reed opcode (not used now)
apbm      =         apm/2 + atr * apdp/2 ; Start from reed

; MIT CSOUND IMPLEMENTATION (NO VIBRATO AND PITCH BENDS)

abell     delay     apbm, .5/ipitch   ; GO TO BELL
arefl     tone      -abell, idamp     ; DAMP/REFLECT ON BELL
aout      atone     abell, idamp      ; GET OUT OF BELL
apbp      delay     arefl, .5/ipitch  ; GO BACK TO REED

imax      =         1*p5/127
kgate     linenr    imax, .02, .5, .001

          outs      aout*ivol*kgate, aout*ivol*kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 7 0 124 1 800 0 100 0
f 2 0 1024 7 0 800 1 124 0 100 0
f 3 0 1024 10 1
f 4 0 1024 10 1 1 1 1 1 1
f 100 0 128 7 0 128 1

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
