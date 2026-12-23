<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 409.csd: The Same FM, Read from a Table
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifm      ftgen     1, 0, 4096, 2, 0         ; AN EMPTY TABLE
ipos      =         0                        ; FILL IT WITH ONE CYCLE OF INSTR 408
while ipos < 4096 do
  iang    =         ipos/4096*6.2831853
          tablew    sin(iang+15000/440*(1-cos(iang))), ipos, gifm
  ipos    =         ipos+1
od

          instr     409                      ; OPTIMIZED STATIC FM
a1        oscil     .45, 440, gifm           ; READ FROM A TABLE CONTAINING MODULATED SIGNAL
          outall    a1                       ; AND PLAY THE OUTPUT
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur
i 409  0     2
</CsScore>
</CsoundSynthesizer>
