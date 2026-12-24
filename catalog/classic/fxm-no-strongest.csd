<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-no-strongest.csd: Take the Loudest Away
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifil     ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 1

          opcode    ArrSrtk2, k[], k[]iOOOPP

kArr[], iOutN, kOutType, kStart, kEnd, kHop, kOrder xin

; INPUT
; iOutN: the number of elements you want to output
; kOutType: 0 (default) = output as sorted values, 1 = output as indices
; kStart: start from this element (inclusive) (default = 0)
; kEnd: end at this element (exclusive) (default = 0 means length of array)
kLast     =         kEnd > lenarray(kArr) || kEnd == 0 ? lenarray(kArr) : kEnd
; kHop: distance from element to element you are regarding (default = 1)
; kOrder: 1 (default) = largest values first, 0 = smalles values first

; PROCEED

; create the array for the result
kRes[]    init      iOutN

; fill this array with the smallest number minus 1 of kArr
; or with the largest numer plus 1 (for kOrder = 0)
kIndx     =         0
          if kOrder == 1 then
kMin      minarray  kArr
          until kIndx == iOutN do
kRes[kIndx] =         kMin-1
kIndx     +=        1
          enduntil
          else
kMax      maxarray  kArr
          until kIndx == iOutN do
kRes[kIndx] =         kMax+1
kIndx     +=        1
          enduntil
          endif

; if necessary, create index array
          if kOutType != 0 then
kIndices[] init      iOutN
          endif

; initialize pointer
kArrPnt   =         kStart

; loop over the elements of the array
          until kArrPnt >= kLast do

; loop over kRes
kResPnt   =         0
          until kResPnt == iOutN do

; 1 ORDER FROM LARGE TO SMALL
          if kOrder == 1 then

; if an el in kRes is smaller than the element we are comparing with
          if kRes[kResPnt] < kArr[kArrPnt] then

; shift the elements right to kResPnt one position to the right
kShiftPnt =         lenarray(kRes)-1
          until kShiftPnt == kResPnt do
kRes[kShiftPnt] =         kRes[kShiftPnt-1]
kShiftPnt -=        1
          enduntil

; then put the element we are comparing with at this position
kRes[kResPnt] =         kArr[kArrPnt]

; if indices array
          if kOutType != 0 then

; shift the elements in kIndices one position to the right
kShiftPnt =         lenarray(kRes)-1
          until kShiftPnt == kResPnt do
kIndices[kShiftPnt] =         kIndices[kShiftPnt-1]
kShiftPnt -=        1
          enduntil

; then put in the index
kIndices[kResPnt] =         kArrPnt
          endif

; and leave the loop
          kgoto Break

          endif

; 2 ORDER FROM SMALL TO LARGE
          else

; if an el in kRes is larger than the element we are comparing with
          if kRes[kResPnt] > kArr[kArrPnt] then

; shift the elements right to kResPnt one position to the right
kShiftPnt =         lenarray(kRes)-1
          until kShiftPnt == kResPnt do
kRes[kShiftPnt] =         kRes[kShiftPnt-1]
kShiftPnt -=        1
          enduntil

; then put the element we are comparing with at this position
kRes[kResPnt] =         kArr[kArrPnt]

; if indices array
          if kOutType != 0 then

; shift the elements in kIndices one position to the right
kShiftPnt =         lenarray(kRes)-1
          until kShiftPnt == kResPnt do
kIndices[kShiftPnt] =         kIndices[kShiftPnt-1]
kShiftPnt -=        1
          enduntil

; then put in the index
kIndices[kResPnt] =         kArrPnt
          endif

; and leave the loop
          kgoto Break

          endif

          endif

; increase res pointer
kResPnt   +=        1

          enduntil

Break:
; increase array pointer
kArrPnt   +=        kHop

          enduntil

; copy array to final result
          if kOutType == 0 then
kOut[]    =         kRes
          else
kOut[]    =         kIndices
          endif

          xout      kOut

          endop

          instr     1               ; bin eingabe Ã¼ber gui

ifftsize  =         2048            ; fft size set to pvstanal default
fsrc      pvstanal  1, 1, 1, gifil  ; create fsig stream from function table
kArr[]    init      ifftsize+2      ; create array for bin data
kflag     pvs2array kArr, fsrc      ; export data to array

; get max bin to apply inversion
iMaxBin   =         20              ; invalue "maxbin"
; kMaxBin = kMaxBin > ifftsize/2 ? ifftsize/2 : kMaxBin ;safety check

; if kflag has reported a new write action ...
knewflag  changed   kflag
          if knewflag == 1 then
; get indices of iMaxBin strongest bins
kStrng[]  ArrSrtk2  kArr, iMaxBin, 1, 0, 0, 2
; set these bins to zero
kndx      =         0
          until kndx == iMaxBin do
          kArr[kStrng[kndx]] = 0
kndx      +=        1
          enduntil
          endif

fres      pvsfromarray kArr         ; read modified data back to fres
aout      pvsynth   fres            ; and resynth
          outs      aout*3.5, aout*3.5

          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
