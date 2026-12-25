<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-live-coding-patterns.csd: Live Coding with Patterns in Arrays
; Hlöðver Sigurðsson. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    StrayLen, i, Sjj
; returns the number of elements in Stray. elements are defined by two seperators as ASCII coded characters: isep1 defaults to 32 (= space), isep2 defaults to 9 (= tab). if just one seperator is used, isep2 equals isep1
Stray, isepA, isepB xin
; ;DEFINE THE SEPERATORS
isep1     =         (isepA == -1 ? 32 : isepA)
isep2     =         (isepA == -1 && isepB == -1 ? 9 : (isepB == -1 ? isep1 : isepB))
Sep1      sprintf   "%c", isep1
Sep2      sprintf   "%c", isep2
; ;INITIALIZE SOME PARAMETERS
ilen      strlen    Stray
icount    =         0             ; number of elements
iwarsep   =         1
indx      =         0
          if ilen == 0 igoto end  ; don't go into the loop if String is empty
loop:
Snext     strsub    Stray, indx, indx+1 ; next sign
isep1p    strcmp    Snext, Sep1   ; returns 0 if Snext is sep1
isep2p    strcmp    Snext, Sep2   ; 0 if Snext is sep2
          if isep1p == 0 || isep2p == 0 then ; if sep1 or sep2
iwarsep   =         1             ; tell the log so
          else                    ; if not
          if iwarsep == 1 then    ; and has been sep1 or sep2 before
icount    =         icount + 1    ; increase counter
iwarsep   =         0             ; and tell you are ot sep1 nor sep2
          endif
          endif
          loop_lt   indx, 1, ilen, loop
end:
          xout      icount
          endop

          opcode    StrayGetNum, k, Skjj
; returns kelindex in Stray. this element must be a number
Str, kelindx, isepA, isepB xin
; ;DEFINE THE SEPERATORS
isep1     =         (isepA == -1 ? 32 : isepA)
isep2     =         (isepA == -1 && isepB == -1 ? 9 : (isepB == -1 ? isep1 : isepB))
Sep1      sprintf   "%c", isep1
Sep2      sprintf   "%c", isep2
; ;INITIALIZE SOME PARAMETERS
Stray     strcpyk   Str           ; make sure to update in performance
klen      strlenk   Stray
kstartsel =         -1            ; startindex for searched element
kendsel   =         -1            ; endindex for searched element
kel       =         0             ; actual number of element while searching
kwarleer  =         1
kndx      =         0
          if klen == 0 kgoto end  ; don't go into the loop if Stray is empty
loop:
Snext     strsubk   Stray, kndx, kndx+1 ; next sign
ksep1p    strcmpk   Snext, Sep1   ; returns 0 if Snext is sep1
ksep2p    strcmpk   Snext, Sep2   ; 0 if Snext is sep2
; ;NEXT SIGN IS NOT SEP1 NOR SEP2
          if ksep1p != 0 && ksep2p != 0 then
          if kwarleer == 1 then   ; first character after a seperator
          if kel == kelindx then  ; if searched element index
kstartsel =         kndx          ; set it
kwarleer  =         0
          else                    ; if not searched element index
kel       =         kel+1         ; increase it
kwarleer  =         0             ; log that it's not a seperator
          endif
          endif
; ;NEXT SIGN IS SEP1 OR SEP2
          else
          if kstartsel > -1 then  ; if this is first selector after searched element
kendsel   =         kndx          ; set iendsel
          kgoto end               ; break
          else
kwarleer  =         1
          endif
          endif
          loop_lt   kndx, 1, klen, loop
end:
Snum      strsubk   Stray, kstartsel, kendsel
Snum      init      "nan"
knum      strtodk   Snum
          xout      knum
          endop

          opcode    patternizer, kkk, iiS
; Give it a string with numbers and it outputs trigger 1 or no-trigger 0
; Example ktrigger patternizer 4, 120, "0 1 2 3"
; Made by Hlödver Sigurdsson 2016
iTimeSignature, iBPM, Spattern xin
kOffTrigger init      -1
iPatLen   StrayLen  Spattern
kPatMax   StrayGetNum Spattern, iPatLen - 1
krate_counter timek
iOneSecond =         kr
iBeatsPerSecond =         iBPM / 60
iTicksPerBeat =         iOneSecond / iBeatsPerSecond
kBeatCounts =         (ceil(kPatMax) >= iTimeSignature ? ceil((kPatMax+0.00001)/iTimeSignature)*iTimeSignature : iTimeSignature)
kPatternLength =         (iTimeSignature < 1 ? ceil(kPatMax) * iTicksPerBeat : kBeatCounts * iTicksPerBeat)
kIndex    init      0
kNextEvent StrayGetNum Spattern, kIndex % iPatLen
kLastEvent StrayGetNum Spattern, (iPatLen - 1)
          if int(krate_counter % kPatternLength) == int(iTicksPerBeat * kLastEvent) then
kOffTrigger +=        1
          endif
          if int(krate_counter % kPatternLength) == int(iTicksPerBeat * kNextEvent) then
kTrigger  =         1
kIndex    +=        1
          else
kTrigger  =         0
          endif
          xout      kTrigger, kOffTrigger, kIndex
          endop

          opcode    reviver, 0, i
instrnum  xin
kActive   active    instrnum
          if kActive < 1 then
          schedkwhen 1, 0, 0, instrnum, 0, 10000
          endif
          endop

giSaw     ftgen     0, 0, 2^10, 10, 1, 1/2, 1/3, 1/4, 1/5, 1/6, 1/7, 1/8, 1/9

          opcode    declick, a, a
ain       xin
          if p3 < 0.2 then
aenv      linseg    0, 0.001, 1, p3 - 0.01, 1, 0.008, 0, 0.01, 0
          else
aenv      linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0
          endif
          xout      ain * aenv    ; apply envelope and write output
          endop

          opcode    phmod, a, ii
; Simple phase modulator
; Hlödver Sigurdsson
iamp0, ifreq xin
iamp      =         iamp0
iamp      =         ampdb(iamp)
aut1      phasor    ifreq
kline     line      ifreq, 0.1, ifreq*2
kline2    line      ifreq*4, 0.1, ifreq
aut2      phasor    ifreq*1.5
aut3      =         aut2*aut2*aut1
aut4      =         aut2*aut3
aut5      declick   aut4*iamp
          xout      aut5/2
          endop

          opcode    sawtooth, a, ii
iamp0, ifreq xin
iamp      =         iamp0
iamp      =         ampdb(iamp)
aut       oscil     iamp, ifreq, giSaw
ares      reson     aut, ifreq/2, ifreq/3.5
asum      sum       aut, ares
aut2      declick   asum/2
          xout      aut
          endop

          opcode    sweet, a, ii
iamp0, ifreq xin
iamp      =         iamp0
iamp      =         ampdb(iamp)
kAmpEnv   adsr      0.2, 0.01, 1, 2
kFreEnv   adsr      0.4, 1.2, 0.7, 2
aSaw1     vco2      iamp, ifreq, 4, 0.5
aSaw2     vco2      iamp, ifreq*1.005, 4, 0.5
aFilt     butlp     (aSaw1+aSaw2), kFreEnv*800+600
adecl     linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0
aOut      =         aFilt*kAmpEnv
aOut      =         aOut*adecl
          xout      aOut*adecl
          endop

          instr     1
          reviver   2             ; revive instrument 2 when 1 pattern round has ended
          reviver   3             ; same for instrument 3
          endin

          instr     2
kTrigger, kOffTrigger, kIndex patternizer 4, 120, "0 1 2 3 3.5"
kFreqs[]  fillarray 400, 500, 500, 700
kDurs[]   fillarray 0.1, 0.1, 0.5, 2
          schedkwhen kTrigger, 0, 0, 100, 0, kDurs[kIndex % lenarray(kDurs)], kFreqs[kIndex % lenarray(kFreqs)], -24
          if kOffTrigger == 1 then
          turnoff
          endif
          endin

          instr     3
kTrigger, kOffTrigger, kIndex patternizer 4, 120, "0 5 9 13"
kFreqs[]  fillarray 90, 120, 150, 95
kDurs[]   fillarray 5, 4, 3, 6
          schedkwhen kTrigger, 0, 0, 100, 0, kDurs[kIndex % lenarray(kDurs)], kFreqs[kIndex % lenarray(kFreqs)], -16
          if kOffTrigger == 1 then
          turnoff
          endif
          endin

          instr     100           ; giving it a named instrument in this particular example causes instrument number conflicts
aout      sweet     p5, p4
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
