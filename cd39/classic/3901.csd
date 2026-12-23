<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3901.csd: Random Notes, or Grains
; Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; RANDOM PITCH, QUASI-SYNCHRONOUS GRANULAR SYNTHESIS
i1        =         cpspch(p4)        ; STARTING CENTER PITCH
i2        =         cpspch(p5)        ; ENDING CENTER PITCH
k2        line      p6, p3, p7        ; DEVIATION AROUND THE CENTER PITCH, IN HZ
k3        line      p8, p3, p9        ; NOTES (GRAINS) PER SECOND, AT LEAST 2
k5        randh     2, k3             ; RANDOM ELEMENT OF THE GRAIN RATE
k4        randh     k2, k3+k5         ; PITCH DEVIATION FOR EACH NOTE
a5        oscili    1, k3+k5, p12     ; ENVELOPE, ONCE FOR EACH NOTE
k6        line      p10, p3, p11      ; AMPLITUDE CHANGE
k1        line      i1, p3, i2        ; CENTER FREQUENCY LINE
a1        oscili    a5*k6, k1+k4, p13 ; ACTUAL SOUND
          outch     1, a1*p14, 2, a1*(1-p14)
          endin
</CsInstruments>
<CsScore>
f3   0  8192  10 1            ; SINE
f10  0  1024  -19 1 .5 270 .5 ; ENVELOPE OF EVERY GRAIN

; ins  strt  dur  pch1   pch2   rand1  rand2  rate1  rate2  amp1  amp2  env  wave  pan
i 1    0     20   8.00   10.00  100    7      30     400    .09   .09   10   3     0.5
i 1    0     20   9.00   9.01   10     7      3      400    .09   .09   10   3     0.1
i 1    0     20   7.00   8.02   500    7      30     400    .09   .09   10   3     0.9
i 1    0     20   6.00   7.03   50     7      3      400    .09   .09   10   3     0.3
i 1    0     20   10.00  6.04   100    7      30     400    .09   .09   10   3     0.7
i 1    0     20   8.06   11.05  10     7      3      400    .09   .09   10   3     0.2
i 1    0     20   8.03   10.11  500    7      30     400    .09   .09   10   3     0.8
i 1    0     20   8.09   5.06   50     7      3      400    .09   .09   10   3     0.4
i 1    0     20   7.09   10.10  100    7      30     400    .09   .09   10   3     0.6
i 1    0     20   7.06   10.09  10     7      3      400    .09   .09   10   3     0.5
</CsScore>
</CsoundSynthesizer>
