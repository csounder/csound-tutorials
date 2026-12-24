<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-grain-basic.csd: The Grain Opcode, Parameter by Parameter
; Bjørn Houdorf. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; First we hear each grain, but later on it sounds more like a drum roll.
gareverbL init      0
gareverbR init      0
giFt1     ftgen     0, 0, 1025, 20, 2, 1            ; GEN20, Hanning window for grain envelope
giFt2     ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 0

          instr     1                               ; Granular synthesis of soundfile
ipitch    =         sr/ftlen(giFt2)                 ; Original frequency of the input sound
kdens1    expon     3, p3, 500
kdens2    expon     4, p3, 400
kdens3    expon     5, p3, 300
kamp      line      1, p3, 0.05
a1        grain     1, ipitch, kdens1, 0, 0, 1, giFt2, giFt1, 1
a2        grain     1, ipitch, kdens2, 0, 0, 1, giFt2, giFt1, 1
a3        grain     1, ipitch, kdens3, 0, 0, 1, giFt2, giFt1, 1
aleft     =         kamp*(a1+a2)
aright    =         kamp*(a2+a3)
          outs      aleft*.56, aright*.56           ; Output granulation
gareverbL =         gareverbL + a1+a2               ; send granulation to Instr 2 (Reverb)
gareverbR =         gareverbR + a2+a3
          endin

          instr     2                               ; Reverb
kkamp     line      0, p3, 0.08
aL        reverb    gareverbL, 10*kkamp             ; reverberate what is in gareverbL
aR        reverb    gareverbR, 10*kkamp             ; and garaverbR
          outs      (kkamp*aL)*.56, (kkamp*aR)*.56  ; and output the result
gareverbL =         0                               ; empty the receivers for the next loop
gareverbR =         0
          endin
</CsInstruments>
<CsScore>
i 1 0 20  ; Granulation
i 2 0 21  ; Reverb
</CsScore>
</CsoundSynthesizer>
