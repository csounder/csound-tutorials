<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03c11.csd: A Sine That Wears Out
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

giSine    ftgen     0, 0, 256, 10, 1        ; sine wave
          seed      0                       ; each time different seed

          instr     1
ktiminstk timeinstk                         ; time in control-cycles
kcount    init      1
          if ktiminstk == kcount * kr then  ; once per second table values manipulation:
kndx      =         0
loop:
krand     random    -.1, .1                 ; random factor for deviations
kval      table     kndx, giSine            ; read old value
knewval   =         kval + (kval * krand)   ; calculate new value
          tablew    knewval, kndx, giSine   ; write new value
          loop_lt   kndx, 1, 256, loop      ; loop construction
kcount    =         kcount + 1              ; increase counter
          endif
asig      poscil    .2, 400, giSine
          outs      asig*3.1, asig*3.1
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
