<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3103.csd: CHAOS: A New Opcode, without C
; New in this edition, for chapter 31 of The Csound Book. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE OPCODE OF THIS CHAPTER, WRITTEN IN CSOUND ITSELF. chaos.c IS THE SAME IN C.
; aout chaos iseed, kgrowth [, kfreq]
          opcode    chaos, a, ikO     ; ANSWER a; ARGUMENTS i, k, OPTIONAL k (DEFAULT 0)
iseed, kgrowth, kfreq xin
kx        init      iseed
kphase    init      0
aout      init      0
kstep     =         (kfreq > 0 ? kfreq/sr : 1)
kn        =         0
          while     kn < ksmps do
kphase    +=        kstep
          if kphase >= 1 then
kphase    -=        1
kx        =         kgrowth*kx*(1-kx) ; THE LOGISTIC MAP
          endif
aout[kn]  =         2*kx-1
kn        +=        1
          od
          xout      aout
          endop

          instr     3103              ; FROM ORDER TO CHAOS
kgrowth   line      p4, p3, p5
asig      chaos     .3, kgrowth, p6
kenv      linseg    0, .02, 1, p3-.12, 1, .1, 0
          outall    dcblock2(asig)*kenv*.35
          endin
</CsInstruments>
<CsScore>
; 880 VALUES A SECOND: THE PERIOD DOUBLES, AND DOUBLES AGAIN
; ins   strt  dur  growth1  growth2  freq
i 3103  0     10   3        3.99     880

; A NEW VALUE FOR EVERY SAMPLE
; ins   strt  dur  growth1  growth2  freq
i 3103  10.5  2    3.7      3.99     0
</CsScore>
</CsoundSynthesizer>
