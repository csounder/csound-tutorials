<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-draw-the-sword.csd: En Garde: Drawing a Sword
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; sr is set by the host

          instr     1         ; read button an trigger a note event accordingly
gkPlaySound init      1       ; Draw sword
          if trigger:k(gkPlaySound,0.5,0)==1 then
          event     "i", 2, 0, -1
          endif
          endin

; UDO for a single resonance partial
          opcode    PARTIAL, a, aaiiiip
aInSig, aQ, iResFreqBase, iResFreqRange, iResOffset, iNPartials, iCount xin
aPartial  mode      aInSig, limit:i (exprand(iResFreqRange) + iResFreqBase, 20, sr/3.1415927), aQ * (2 ^ random(-iResOffset, iResOffset))
aMix      =         0
          if iCount<=iNPartials then
aMix      PARTIAL   aInSig, aQ, iResFreqBase, iResFreqRange, iResOffset, iNPartials, iCount+1
          endif
          xout      aPartial + aMix
          endop

          instr     2         ; 'drawing a sword' sound effect

; drawing of the sword part of the sound
iDrawDur  =         0.7       ; Drawing sword: Duration, 0.01 to 2
iRoughness =         1000     ; Drawing sword: Density, 100 to 10000
kEnv      expseg    0.1, 0.3 * (iDrawDur/0.7), 1, iDrawDur-0.4, 1, 0.1 * (iDrawDur/0.7), 0.1, 1, 0.1
aDraw     dust2     0.1*(kEnv-0.1), iRoughness
aDraw     reson     aDraw, 8000, 3000, 1
iFB       =         0.17      ; Drawing sword: Feedback, 0 to 0.249
aFreq1    expseg    300, (0.3*(iDrawDur/0.7)) + (iDrawDur-0.4), 811, 1, 811
aFreq2    expseg    717, (0.3*(iDrawDur/0.7)) + (iDrawDur-0.4), 933, 1, 933
aDraw     wguide2   aDraw, aFreq1, aFreq2, 10000, 10000, iFB, iFB
aDraw     wguide2   aDraw, aFreq1, aFreq2, 10000, 10000, iFB, iFB
aDraw     dcblock2  aDraw
; outs  aDraw * 1, aDraw * 1

; ringing
          seed      879
aQ        linseg    1, (0.3*(iDrawDur/0.7)) + (iDrawDur-0.4), 1, 0.05, 800
iResFreqBase =         1400   ; Ringing: Frequency base, 500 to 6000
iResFreqRange =         5880  ; Ringing: Frequency range, 500 to 12000
iNPartials =         10
aRing     PARTIAL   aDraw, aQ, iResFreqBase, iResFreqRange, 2, 20
aRing     *=        1
          outs      aRing*.84, aRing*.84

; wait until resonance has died away before turning off instrument
          if rms:k(aRing)<0dbfs*0.00001 && timeinsts() > 1 then
          turnoff
          endif
          endin
</CsInstruments>
<CsScore>
; draw the sword five times
i 2 0  -1
i 2 4  -1
i 2 8  -1
i 2 12 -1
i 2 16 -1
e 22
</CsScore>
</CsoundSynthesizer>
