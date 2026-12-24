<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-no-strongest-modern.csd: Take the Loudest Away
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gfil@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

opcode ArrSrtk2, k[], k[]iOOOPP

  kArr:k[], iOutN:i, kOutType:k, kStart:k, kEnd:k, kHop:k, kOrder:k xin

  // input
  // iOutN: the number of elements you want to output
  // kOutType: 0 (default) = output as sorted values, 1 = output as indices
  // kStart: start from this element (inclusive) (default = 0)
  // kEnd: end at this element (exclusive) (default = 0 means length of array)
  Last:k = kEnd > lenarray(kArr) || kEnd == 0 ? lenarray(kArr) : kEnd
  // kHop: distance from element to element you are regarding (default = 1)
  // kOrder: 1 (default) = largest values first, 0 = smalles values first

  // proceed

  // create the array for the result
  kRes:k[] init iOutN

  // fill this array with the smallest number minus 1 of kArr
  // or with the largest numer plus 1 (for kOrder = 0)
  Indx:k = 0
  if kOrder == 1 then
  kMin:k = minarray:k(kArr)
  until Indx == iOutN do
  kRes[Indx] = kMin - 1
  Indx += 1
  enduntil
  else
  kMax:k = maxarray:k(kArr)
  until Indx == iOutN do
  kRes[Indx] = kMax + 1
  Indx += 1
  enduntil
  endif

  // if necessary, create index array
  if kOutType != 0 then
  kIndices:k[] init iOutN
  endif

  // initialize pointer
  ArrPnt:k = kStart

  // loop over the elements of the array
  until ArrPnt >= Last do

  // loop over kRes
  ResPnt:k = 0
  until ResPnt == iOutN do

  // 1 order from large to small
  if kOrder == 1 then

  // if an el in kRes is smaller than the element we are comparing with
  if kRes[ResPnt] < kArr[ArrPnt] then

  // shift the elements right to kResPnt one position to the right
  ShiftPnt:k = lenarray(kRes) - 1
  until ShiftPnt == ResPnt do
  kRes[ShiftPnt] = kRes[ShiftPnt - 1]
  ShiftPnt -= 1
  enduntil

  // then put the element we are comparing with at this position
  kRes[ResPnt] = kArr[ArrPnt]

  // if indices array
  if kOutType != 0 then

  // shift the elements in kIndices one position to the right
  ShiftPnt = lenarray(kRes) - 1
  until ShiftPnt == ResPnt do
  kIndices[ShiftPnt] = kIndices[ShiftPnt - 1]
  ShiftPnt -= 1
  enduntil

  // then put in the index
  kIndices[ResPnt] = ArrPnt
  endif

  // and leave the loop
  kgoto Break

  endif

  // 2 order from small to large
  else

  // if an el in kRes is larger than the element we are comparing with
  if kRes[ResPnt] > kArr[ArrPnt] then

  // shift the elements right to kResPnt one position to the right
  ShiftPnt = lenarray(kRes) - 1
  until ShiftPnt == ResPnt do
  kRes[ShiftPnt] = kRes[ShiftPnt - 1]
  ShiftPnt -= 1
  enduntil

  // then put the element we are comparing with at this position
  kRes[ResPnt] = kArr[ArrPnt]

  // if indices array
  if kOutType != 0 then

  // shift the elements in kIndices one position to the right
  ShiftPnt = lenarray(kRes) - 1
  until ShiftPnt == ResPnt do
  kIndices[ShiftPnt] = kIndices[ShiftPnt - 1]
  ShiftPnt -= 1
  enduntil

  // then put in the index
  kIndices[ResPnt] = ArrPnt
  endif

  // and leave the loop
  kgoto Break

  endif

  endif

  // increase res pointer
  ResPnt += 1

  enduntil

Break:
  // increase array pointer
  ArrPnt += kHop

  enduntil

  // copy array to final result
  if kOutType == 0 then
  kOut[] = kRes
  else
  kOut[] = kIndices
  endif

  xout kOut

endop

instr 1                           // bin eingabe Ã¼ber gui

  fftsize:i = 2048                // fft size set to pvstanal default
  fsrc:f = pvstanal:f(1, 1, 1, gfil) // create fsig stream from function table
  kArr:k[] init fftsize + 2       // create array for bin data
  flag:k = pvs2array(kArr, fsrc)  // export data to array

  // get max bin to apply inversion
  MaxBin:i = 20                   // invalue "maxbin"
  // kMaxBin = kMaxBin > ifftsize/2 ? ifftsize/2 : kMaxBin ;safety check

  // if kflag has reported a new write action ...
  newflag:k = changed(flag)
  if newflag == 1 then
  // get indices of iMaxBin strongest bins
  kStrng:k[] = ArrSrtk2(kArr, MaxBin, 1, 0, 0, 2)
  // set these bins to zero
  ndx:k = 0
  until ndx == MaxBin do
  kArr[kStrng[ndx]] = 0
  ndx += 1
  enduntil
  endif

  fres:f = pvsfromarray(kArr)     // read modified data back to fres
  aout:a = pvsynth(fres)          // and resynth
  outs aout * 3.5, aout * 3.5

endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
