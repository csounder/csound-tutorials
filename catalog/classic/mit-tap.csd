<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-tap.csd: A Sound Passes the Listener
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asource   buzz      1, 440, 20, 1
atime     linseg    1, p3/2, .01, p3/2, 1  ; TRACE A DISTANCE IN SECS
ampfac    =         1/atime/atime          ; AND CALC AN AMP FACTOR
adump     delayr    1
amove     deltapi   atime                  ; MOVE SOUND SOURCE PAST
          delayw    asource                ; THE LISTENER
          outall    (amove * ampfac)/10923
          endin
</CsInstruments>
<CsScore>
; f1 0 8192 10 1
f 1 0 4096 10 1
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
