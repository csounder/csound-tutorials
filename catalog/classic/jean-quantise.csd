<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-quantise.csd: Quantize a Control
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_kquantise, kk, kkkkki
ksig, kmode, kstep, kquality, kparam, ifn_scales xin

kquality  limit     kquality, 0, 1
          if kmode == 0 kgoto Bypass
          if kmode == 1 kgoto Linear
          if kmode == 2 kgoto Multiply
          if kmode == 3 kgoto Scale

; Bypass mode, copy input to output
Bypass:
kout      =         ksig
ktrig     =         0
          kgoto Output

; Linear mode
Linear:
kout      =         ksig + (round(ksig/kstep) * kstep - ksig) * kquality
ktrig     changed   kout
          kgoto Output

; Multiply mode
Multiply:
kquant    =         kstep * kparam
kout      =         ksig + (round(ksig/kquant) * kquant - ksig) * kquality
ktrig     changed   kout
          kgoto Output

; Scale mode
Scale:
          if changed(ksig) == 1 then  ; only process if ksig changes
; Calculate the octave and 12-tone equal-tempered note
krelativenote =         log2(ksig / kparam)
koctave   =         2^(int(krelativenote))
knote     =         round(frac(krelativenote) * 12)
kscalefn  tablei    kstep, ifn_scales, 0, 0, 1
krealnote tablekt   knote, kscalefn, 0
kout      =         kparam * koctave * krealnote
          endif
ktrig     changed   kout

; Output the signal and trigger
Output:
          xout      kout, ktrig
          endop

          instr     1
; Create a rising exponential curve
kifm      expon     1, p3, 4
kifm      =         kifm * 110        ; Multiply by base frequency

; Set m_kquantise parameters
kmode     =         p4
kstep     =         p5
kquality  =         p6
kparam    =         p7
ifn       =         2                 ; The scales function table
; Quantise the control signal
kfm, ktrig m_kquantise kifm, kmode, kstep, kquality, kparam, ifn
a1        oscil     1, kfm, 1
          outs      a1*.85, a1*.85
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1
f 2 0 2 -2 4 5
f 4 0 12 -2 1 1.1225 1.1225 1.2599 1.3348 1.3348 1.4983 1.4983 1.6818 1.6818 1.8877 2
f 5 0 12 -2 1 1.1225 1.1892 1.1892 1.3348 1.3348 1.4983 1.5874 1.5874 1.7818 1.7818 2

i 1 0 10 1 20 1  1
i 1 + .  1 20 .5 1
i 1 . .  2 2  1  13.75
i 1 . .  2 4  1  13.75
i 1 . .  3 0  1  27.5
i 1 . .  3 1  1  27.5
e
</CsScore>
</CsoundSynthesizer>
