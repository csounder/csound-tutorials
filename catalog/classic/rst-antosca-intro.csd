<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-antosca-intro.csd: Intro: Plucks, Echoes and Swells
; Steve Antosca. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INTRO.ORC         ; first 61seconds

garvbsig  init      0                                  ; global audio reverb signal initialization

          instr     50                                 ; percussive drum instrument
asig      pluck     .0401, 100, 45, 0, 4, .5, 9        ; Karplus-Strong drum algorithm
          outs      asig, asig                         ; left & right output of direct audio
garvbsig  =         garvbsig + asig                    ; add audio to audio receiver prior to pan
          endin

          instr     99                                 ; global reverb instrument
irvbtime  =         p4                                 ; seconds for signal to decay 60 dB
asig2     reverb    garvbsig, irvbtime                 ; put global sig into reverb
          outs1     asig2                              ; output reverb signal left
          outs2     asig2                              ; output reverb signal right
garvbsig  =         0                                  ; reinitialize
          endin

          instr     1
ishift    =         p4                                 ; pitch shift
ipch      =         cpspch(p5)                         ; converts p5 to cps
ioct      =         octpch(p5)                         ; converts p5 to oct
kadsr     linseg    0, p3/3, 1.0, p3/3, 1.0, p3/3, 0   ; ADSR envelope
kmodi     linseg    0, p3/3, 5, p3/3, 3, p3/3, 0       ; ADSR envelope for I
kmodr     linseg    p6, p3, p7                         ; lineseg from p6 to p7 in p3 seconds
a1        =         kmodi * (kmodr - 1/kmodr)/2
a1ndx     =         abs(a1 * 2/20)                     ; normalized from 0-1
a2        =         kmodi * (kmodr + 1/kmodr)/2
a3        tablei    a1ndx, 3, 1                        ; interpolated table lookup
; index, ifn, ixmode (normalized =1)
ao1       oscil     a1, ipch, 2                        ; cosine table
a4        =         exp(-0.5*a3+ao1)                   ; exp increase for oscil amp
ao2       oscil     a2 * ipch, ipch, 2                 ; cosine table
aoutl     oscil     .0032 * kadsr * a4, ao2+cpsoct(ioct+ishift), 1 ; left output
aoutr     oscil     .0032 * kadsr * a4, ao2+cpsoct(ioct-ishift), 1 ; right output
          outs      aoutl, aoutr
          endin

          instr     2
ishift    =         p4                                 ; pitch shift
ipch      =         cpspch(p5)                         ; converts p5 to cps
ioct      =         octpch(p5)                         ; converts p5 to oct
kvib      oscil     1/120, ipch/50, 1                  ; vibrato
ag        pluck     p6, cpsoct(ioct+kvib), 1000, 1, 1  ; amp, kcps, icps, ifn, imeth (1 - 6)
aglt      pluck     p6, cpsoct(ioct+ishift), 1000, 1, 1
agrt      pluck     p6, cpsoct(ioct-ishift), 1000, 1, 1
adump     delayr    0.3                                ; delay time of 0.3 sec
ad1       deltap    0.2                                ; delay 200 msec.
ad2       deltap    0.25                               ; delay 250 msec.
          delayw    ag                                 ; put source signal into delay line
          outs      aglt+ad1, agrt+ad2                 ; left & right outputs combined with tap delay
          endin

          instr     3
ishift    =         p4                                 ; pitch shift
ipch      =         cpspch(p5)                         ; converts p5 to cps
ioct      =         octpch(p5)                         ; converts p5 to oct
kadsr     linseg    0, p3/3, 1.5, p3/3, 1.5, p3/3, 0   ; ADSR envelope
kmodi     linseg    0, p3/3, 6, p3/3, 4, p3/3, 0       ; ADSR envelope for I
kmodr     linseg    p6, p3, p7                         ; lineseg from p6 to p7 in p3 seconds
a1        =         kmodi * (kmodr - 1/kmodr)/2
a1ndx     =         abs(a1 * 2/20)                     ; a1*2 is arg normalized from 0-1
a2        =         kmodi * (kmodr + 1/kmodr)/2
a3        tablei    a1ndx, 3, 1                        ; interpolated table lookup
; index, ifn, ixmode (normalized =1)
ao1       oscil     a1, ipch, 2                        ; cosine table
a4        =         exp(-0.5*a3+ao1)                   ; exp increase for oscil amp
ao2       oscil     a2 * ipch, ipch, 2                 ; cosine table
aoutl     oscil     .0032 * kadsr * a4, ao2+cpsoct(ioct+ishift), 1 ; left output
aoutr     oscil     .0032 * kadsr * a4, ao2+cpsoct(ioct-ishift), 1 ; right output
          outs      aoutl, aoutr
          endin

          instr     4
ishift    =         p4                                 ; pitch shift
ipch      =         cpspch(p5)                         ; converts p5 to cps
ioct      =         octpch(p5)                         ; converts p5 to oct
kvib      oscil     1/60, ipch/25, 1                   ; vibrato
ag        pluck     p6, cpsoct(ioct+kvib), 1000, 1, 1  ; amp, kcps, icps, ifn, imeth (1 - 6)
aglt      pluck     p6, cpsoct(ioct+ishift), 1000, 1, 1
agrt      pluck     p6, cpsoct(ioct-ishift), 1000, 1, 1
adump     delayr    0.5                                ; delay time of 500 msec
ad1       deltap    0.2                                ; delay 200 msec
ad2       deltap    0.25                               ; delay 250 msec
          delayw    ag                                 ; put source signal into delay line
          outs      aglt+ad1, agrt+ad2                 ; left & right outputs combined with tap delay
          endin

          instr     51                                 ; percussive drum instrument
asig      pluck     .0401, 75, 25, 0, 4, .5, 1         ; Karplus-Strong drum algorithm
          outs      asig, asig                         ; left & right output of direct audio
garvbsig  =         garvbsig + asig                    ; add audio to audio receiver prior to pan
          endin

          instr     98                                 ; global reverb instrument
irvbtime  =         p4                                 ; seconds for signal to decay 60 dB
asig2     reverb    garvbsig, irvbtime                 ; put global sig into reverb
          outs1     asig2                              ; output reverb signal left
          outs2     asig2                              ; output reverb signal right
garvbsig  =         0                                  ; reinitialize
          endin

          instr     5
ishift    =         p4                                 ; pitch shift
ipch      =         cpspch(p5)                         ; converts p5 to cps
ioct      =         octpch(p5)                         ; converts p5 to oct
kadsr     linseg    0, p3/3, 2, p3/3, 2.75, p3/3, 0    ; ADSR envelope
kmodi     linseg    0, p3/3, 7, p3/3, 5, p3/3, 0       ; ADSR envelope for I
kmodr     linseg    p6, p3, p7                         ; lineseg from p6 to p7 in p3 seconds
a1        =         kmodi * (kmodr - 1/kmodr)/2
a1ndx     =         abs(a1 * 2/20)                     ; a1*2 is arg normalized from 0-1
a2        =         kmodi * (kmodr + 1/kmodr)/2
a3        tablei    a1ndx, 3, 1                        ; interpolated table lookup
; index, ifn, ixmode (normalized =1)
ao1       oscil     a1, ipch, 2                        ; cosine table
a4        =         exp(-0.5*a3+ao1)                   ; exp increase for oscil amp
ao2       oscil     a2 * ipch, ipch, 2                 ; cosine table
aoutl     oscil     .000641 * kadsr * a4, ao2+cpsoct(ioct+ishift), 1 ; left output
aoutr     oscil     .000641 * kadsr * a4, ao2+cpsoct(ioct-ishift), 1 ; right output
          outs      aoutl, aoutr
          endin

          instr     6
ishift    =         p4                                 ; pitch shift
ipch      =         cpspch(p5)                         ; converts p5 to cps
ioct      =         octpch(p5)                         ; converts p5 to oct
kvib      oscil     1/30, ipch/25, 1                   ; vibrato
ag        pluck     p6, cpsoct(ioct+kvib), 1000, 1, 1  ; amp, kcps, icps, ifn, imeth (1 - 6)
aglt      pluck     p6, cpsoct(ioct+ishift), 1000, 1, 1
agrt      pluck     p6, cpsoct(ioct-ishift), 1000, 1, 1
adump     delayr    0.3                                ; delay time of 300 msec
ad1       deltap    0.25                               ; delay 250 msec
ad2       deltap    0.2                                ; delay 200 msec
          delayw    ag                                 ; put source signal into delay line
          outs      aglt+ad1, agrt+ad2                 ; left & right outputs combined with tap delay
          endin
</CsInstruments>
<CsScore>
; INTRO.SCO ; first 61 seconds

f 1 0 1024 10 1  ; sine wave
f 2 0 1024 11 1  ; cosine wave
f 3 0 1024 -12 20.0  ; unscaled ln(I(x)) from 0 to 20.0
; p4 = pre-normalized

; DRUM1
; p1   p2   p3   p4
; instr strt dur rvbtime
i 99    0    12  6

i 50 0 6

; p1 p2 p3 p4 p5 p6 p7
; instr start dur ptchift note pointA pointB
i 1     0     22  .01     7.06 2      .2  ; F# .008 = 10 cents
i 1     .     .   .       8.01 .      .  ; C#
i 1     .     .   .       8.06 .      .  ; F#
i 1     .     .   .       8.10 .      .  ; A#
i 1     .     .   .       8.11 .      .  ; B
i 1     .     .   .       9.04 .      .  ; E

; p1 p2 p3 p4 p5 p6
; instr start dur   ptchift note amp
i 2     7     15    .01     7.07 .00385  ; G
i 2     7.5   14.5  .04     8.03 .00401  ; D
i 2     7.75  14.25 .07     8.05 .00417  ; F
i 2     8     14    1       8.09 .00433  ; A
i 2     8.25  13.75 1.5     8.10 .00449  ; Bb
i 2     8.5   13.5  1.75    9.03 .00481  ; D

; p1 p2 p3 p4 p5 p6 p7
; instr start dur ptchift note pointA pointB
i 3     15    20  .01     7.00 2      .2  ; C .01 = 12 cents
i 3     .     .   .       8.00 .      .  ; C
i 3     .     .   .       8.06 .      .  ; F#
i 3     .     .   .       8.10 .      .  ; A#
i 3     .     .   .       9.03 .      .  ; D#
i 3     .     .   .       9.09 .      .  ; A

; p1 p2 p3 p4 p5 p6
; instr start dur   ptchift note amp
i 4     21    14    .01     7.10 .00385  ; A#
i 4     21.25 13.75 .015    8.01 .00417  ; C#
i 4     21.5  13.5  .02     8.02 .00449  ; D
i 4     21.8  13.2  .025    8.06 .00497  ; F#
i 4     22.25 12.75 .015    9.02 .00529  ; D
i 4     22.45 12.55 .02     8.10 .00545  ; A#
i 4     22.75 12.25 .01     8.08 .00561  ; G#
i 4     22.95 12.05 .01     8.07 .00577  ; G
i 4     23.25 11.75 .015    9.02 .00593  ; D
i 4     23.35 11.65 .01     8.05 .00609  ; F
i 4     23.5  11.5  .02     8.08 .00625  ; G#
i 4     23.95 11.05 .025    8.07 .00625  ; G

; drum2
; p1 p2 p3 p4
; instr strt dur rvbtime
i 98    32   8   10

i 51 32 7

; p1 p2 p3 p4 p5 p6 p7
; instr start dur ptchift note pointA pointB
i 5     37    3   .02     7.05 3      .1  ; F .02 = 24 cents (Pythagorean comma)
i 5     .     3   .       8.02 .      .  ; D
i 5     .     3   .       8.07 .      .  ; G
i 5     .     3   .       8.10 .      .  ; A#
i 5     .     3   .       9.03 .      .  ; D#
i 5     .     3   .       9.09 .      .  ; A

; p1 p2 p3 p4 p5 p6
; instr start dur ptchift note amp
e
</CsScore>
</CsoundSynthesizer>
