<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4103.csd: A Talking Saxophone
; Ileana Perez Velazquez. From The Csound Book, CD-ROM chapter 41. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; SPEECH FROM AN LPC ANALYSIS
; P4, P5 WHERE IN THE ANALYSIS THE NOTE STARTS AND ENDS
; P6 SPEED OF THE SAXOPHONE, P7 AMPLITUDE
; P8 THRESHOLD: ABOVE THIS ERROR THE FRAME IS NOISE
ktime     line      p4, p3, p5
krmsr, krmso, kerr, kcps lpread ktime, "talk.lpc", 32
          if        kerr > p8 kgoto noise
asig      diskin2   "altosax.aif", p6, .1, 1 ; A SAXOPHONE FOR THE VOWELS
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
; ins  strt  dur  from  to  speed  amp  thresh
i 1    0     6    0     6   1      .55  .3

; SLOWER
; ins  strt  dur  from  to  speed  amp  thresh
i 1    6.5   12   0     6   1      .6   .3

; TWO SAXOPHONES
; ins  strt  dur  from  to  speed  amp  thresh
i 1    19    12   0     6   .5     .45  .3
i 1    19    12   0     6   .75    .35  .3
</CsScore>
</CsoundSynthesizer>
