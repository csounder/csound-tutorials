<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03c18.csd: A Level That Wanders in Decibels
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

giSine    ftgen     0, 0, 2^10, 10, 1
          seed      0

          instr     1
iupper    =         0               ; upper and ...
ilower    =         -24             ; ... lower limit in dB
ival1     random    ilower, iupper  ; starting value
loop:
idurloop  random    .5, 2           ; duration of each loop
          timout    0, idurloop, play
          reinit    loop
play:
ival2     random    ilower, iupper  ; final value
kdb       linseg    ival1, idurloop, ival2
ival1     =         ival2           ; let ival2 be ival1 for next loop
          rireturn                  ; end reinit section
aTone     poscil    ampdb(kdb), 400, giSine
          outs      aTone*.86, aTone*.86
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
