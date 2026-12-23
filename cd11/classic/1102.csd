<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1102.csd: A Cybil Score inside Csound
; Jean Piché. From The Csound Book, CD-ROM chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      11
          instr     100               ; THE CYBIL COMMANDS, ONE BY ONE
idur      =         p4
icount    =         0
istart    =         0
loop:
ip3       =         2*.1              ; p3 {sq 2 60s}* {pa 2};
ip4       random    100, 900          ; p4 {sq {ran i 100 900} 60s};
ip4       =         int(ip4)
ip5       =         40*(90/40)^(istart/idur) ; p5 {lo f 40 90 60s};
          event_i   "i", 1, istart, ip3, ip4, ip5
istart    =         istart+.1         ; p2 {sq .1 60s};
icount    =         icount+1
          if        icount < idur*10 igoto loop
          endin

          instr     1
kenv      expseg    .001, .005, 1, p3-.005, .001
asig      foscili   kenv*ampdb(p5-90)*.45, p4, 1, 1.5, 2*kenv, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; ins  strt  dur  seconds
i 100  0     0    60

e 61 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
