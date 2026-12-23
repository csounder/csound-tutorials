<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4102.csd: From Speech to Whisper
; Ileana Perez Velazquez. From The Csound Book, CD-ROM chapter 41. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SPEECH FROM AN LPC ANALYSIS
; P4, P5 WHERE IN THE ANALYSIS THE NOTE STARTS AND ENDS
; P6 TRANSPOSITION, P7 AMPLITUDE
; P8 THRESHOLD: ABOVE THIS ERROR THE FRAME IS NOISE
ktime     line      p4, p3, p5
krmsr, krmso, kerr, kcps lpread ktime, "talk.lpc", 32
          if        kerr > p8 kgoto noise
kpch      =         (kcps > 60 ? kcps : 110)*p6
asig      buzz      krmsr*20, kpch, int(16000/kpch), 1 ; A PULSE FOR THE VOWELS
          kgoto     filt
noise:
asig      rand      krmsr             ; A NOISE FOR THE CONSONANTS
filt:
aout      lpreson   asig              ; BOTH GO THROUGH THE FILTER
aout      gain      aout, krmso
aenv      linseg    0, .06, 1, p3-.07, 1, .01, 0
          outall    aout*aenv*p7/32768
          endin
</CsInstruments>
<CsScore>
f1   0  1024  9 1 1 0 ; SINE

; ORIGINAL SPEED
; ins  strt  dur  from  to  trans  amp  thresh
i 1    0     6    0     6   1      .16  .3

; SLOWER, THE SAME PITCH
; ins  strt  dur  from  to  trans  amp  thresh
i 1    6.5   15   0     6   1      .42  .3

; THRESHOLD 0: ALL NOISE, A WHISPER
; ins  strt  dur  from  to  trans  amp  thresh
i 1    22    15   0     6   1      .6   0

; AN OCTAVE LOWER
; ins  strt  dur  from  to  trans  amp  thresh
i 1    37.5  15   0     6   .5     .2   .3
</CsScore>
</CsoundSynthesizer>
