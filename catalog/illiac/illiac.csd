<CsoundSynthesizer>
; A small ILLIAC. Csound composes, listens to its own rules, and plays. Every time it is another piece.
; After "Illiac Suite" by Lejaren Hiller and Leonard Isaacson, 1956. From Dr.B's Csound Instrument Library, Dr.B & Dr.C
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

seed 0                                        ; other numbers every time

giSine  ftgen 0, 0, 8192, 10, 1, .5, .33, .22, .16, .1, .07, .05
giWhite ftgen 0, 0, 16, -2, 0, 2, 4, 5, 7, 9, 11, 12, 14, 16, 17, 19, 21, 23, 24, 26
giLow   ftgen 0, 0, 32, -2, 0                 ; here the machine writes down the cello
giHigh  ftgen 0, 0, 32, -2, 0                 ; and here the violin
giN     init 11                               ; tones in one phrase
gaRoom  init 0

; ---- the rules: 1 = keep it, 0 = throw it away. iother = -1: this voice is alone
opcode Rules, i, iiiiiii
 inew, iold, ibefore, ipos, ihome, iother, iotherold xin
 iok     =  1
 istep   =  inew-iold
 ilast   =  iold-ibefore
 if ipos == 0 || ipos == giN-1 then           ; begin and end at home, on C
  if (inew-ihome)%12 != 0 then
   iok   =  0
  endif
 endif
 if ipos > 0 then
  if abs(istep) == 6 || abs(istep) > 9 || istep == 0 then
   iok   =  0                                 ; no tritone, nothing larger than a sixth, no tone twice
  endif
 endif
 if ipos > 1 && abs(ilast) > 4 && (ilast*istep > 0 || abs(istep) > 4) then
  iok    =  0                                 ; after a leap, turn back
 endif
 if ipos == giN-1 && abs(istep) > 2 then
  iok    =  0                                 ; the last step is a small one
 endif
 if iother >= 0 then
  itogether = (inew-iother)%12
  if itogether != 0 && itogether != 3 && itogether != 4 && itogether != 7 && itogether != 8 && itogether != 9 then
   iok   =  0                                 ; only consonances
  endif
  if ipos > 0 && (itogether == 0 || itogether == 7) && istep*(iother-iotherold) > 0 then
   iok   =  0                                 ; no parallel fifths and octaves
  endif
 endif
 xout iok
endop

; ---- the composer
instr 1
 ivoice  =  0
 ithrown =  0
 while ivoice < 2 do
  itable =  (ivoice == 0 ? giLow : giHigh)
  ibase  =  (ivoice == 0 ? 48 : 60)
  ipos   =  0
  itry   =  0
  while ipos < giN do
   idice   random 0, 14.999                   ; draw a number ...
   inew    =  ibase+table(int(idice), giWhite) ; ... and make a tone out of it
   iold    table max(0, ipos-1), itable
   ibefore table max(0, ipos-2), itable
   iother  =  -1
   iothero =  -1
   if ivoice == 1 then
    iother  table ipos, giLow
    iothero table max(0, ipos-1), giLow
   endif
   iok     Rules inew, iold, ibefore, ipos, ibase, iother, iothero
   if iok == 1 then
           tableiw inew, ipos, itable         ; keep it
    ipos   =  ipos+1
    itry   =  0
   else
    ithrown =  ithrown+1
    itry   =  itry+1
    if itry > 50 then                         ; fifty times no: begin the voice again, as in 1956
     ipos  =  0
     itry  =  0
    endif
   endif
  od
  ivoice =  ivoice+1
 od
 prints "The machine threw away %d tones, and kept %d.\n", ithrown, 2*giN
 ibeat   random .38, .8                       ; every phrase has its own tempo
 indx    =  0
 while indx < giN do
  ilow   table indx, giLow
  ihigh  table indx, giHigh
  ilong  =  (indx == giN-1 ? 2.5 : 1)
         event_i "i", 2, indx*ibeat, ibeat*ilong, ilow, .16, .3
         event_i "i", 2, indx*ibeat, ibeat*ilong, ihigh, .13, .7
  indx   =  indx+1
 od
 if p4 > 1 then
         event_i "i", 1, (giN+2.5)*ibeat, .1, p4-1  ; and then the next phrase
 endif
endin

; ---- a bowed string, very simple
instr 2
 aenv    linsegr 0, .07, 1, .2, .8, .25, 0
 kvib    linseg 0, .25, 0, .3, 1, 1, 1
 klfo    lfo .004*kvib, 5.4
 asig    poscil3 p5*aenv, cpsmidinn(p4)*(1+klfo), giSine
 asig    butterlp asig, 1200+p4*40
 aL, aR  pan2 asig, p6
         outs aL, aR
 gaRoom  =  gaRoom+asig*.25
endin

instr 99
 aL, aR  reverbsc gaRoom, gaRoom, .82, 8000
         outs aL, aR
 gaRoom  =  0
endin
</CsInstruments>
<CsScore>
i 99 0 75
i 1  0 .1 8     ; eight phrases
</CsScore>
</CsoundSynthesizer>
