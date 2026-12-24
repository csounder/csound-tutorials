<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-ciarpluck.csd: Six Ways to Pluck
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; PLUCK        KAMP,KCPS,ICPS,IFN,IMETH[,IPARM1,IPARM2]
; KAMP =  AMPLITUDE
; KCPS
; ICPS =  INTENDED PITCH, SEE THE BOOK
; IFN  =  FILE NO OF A STORED FUNCTION USED TO INIT CYCLIC DECAY BUFFER 0=RAND
; IMETH = P4 METHOD OF NATURAL DECAY
; 1 = SIMPLE AVERAGING
; 2 = STRETCHED AVERAGING
; 3 = SIMPLE DRUM
; 4 = STRETCHED DRUM
; 5 = WEIGHTED AVERAGING
; 6 = 1ST ORDER RECRSIVE FILTER

          instr     1
imeth     =         p4
istrch1   =         p5
istrch2   =         p6

apluck    pluck     .61, 220, 220, 0, imeth, istrch1, istrch2
          outall    apluck
          endin
</CsInstruments>
<CsScore>
; PLUCK.SCO
;  pluck        kamp,kcps,icps,ifn,imeth[,iparm1,iparm2]
; KAMP = AMPLITUDE
; KCPS
; ICPS = INTENDED PITCH, SEE THE BOOK
; Ifn = file no of a stored function used to init cyclic decay buffer 0=rand
; IMETH = P4 METHOD OF NATURAL DECAY
; 1 = SIMPLE AVERAGING
; 2 = STRETCHED AVERAGING
; 3 = SIMPLE DRUM
; 4 = STRETCHED DRUM
; 5 = WEIGHTED AVERAGING
; 6 = 1ST ORDER RECRSIVE FILTER

i 1 0 2 1 1 1
f 0 3
s
i 1 0 2 2 1 1
f 0 3
s
i 1 0 2 3 1 1
f 0 3
s
i 1 0 2 4 1 1
f 0 3
s
i 1 0 2 5 .5 .5
f 0 3
s
i 1 0 2 6 1 1
e
</CsScore>
</CsoundSynthesizer>
