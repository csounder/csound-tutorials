<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-compressor-curve.csd: Draw the Compressor's Curve
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kthresh   init      0.143                       ; Threshold, 0 to 1
kcomp     init      0.25                        ; Compress, 0 to 1
kcurve    init      2.6                         ; Curve, -20 to 20
kceil     init      0                           ; Ceiling, 0 to 1
katt      init      0.3                         ; Attack, 0.01 to 1
krel      init      0.3                         ; Release, 0.01 to 1
ksmooth   init      0.1                         ; Smoothing, 0.01 to 1
kPreGain  init      2.4                         ; Pre-gain, 0.5 to 10
ksense    init      3                           ; Sensitivity, 1 to 10
kmix      init      1                           ; Mix, 0 to 1
klev      init      0.5                         ; Level, 0 to 5

kpeg      metro     2                           ; maximum rate at which table will be rebuilt upon receipt of changes to Threshold, Compress, Curve or Ceiling
          if kpeg==1 then
          if changed(kthresh,kcomp,kcurve,kceil)==1 then
          reinit    REBUILD_TABLE
          endif
          endif
REBUILD_TABLE:
icurve    =         i(kcurve)
ithresh   =         i(kthresh)
iTabLen   =         4096
ithreshi  =         int(iTabLen*ithresh)        ; threshold as a table point x value
irem      =         iTabLen-ithreshi            ; remainder table points
iceil     =         i(kceil)
irem1     =         int(irem*(1-iceil))
irem2     =         irem-irem1
icomp     =         i(kcomp)
giTransferFunc ftgen     1, 0, iTabLen, 16, 0, ithreshi, 0, ithresh*icomp, irem1, icurve, 1, irem2, 0, 1
          chnset    "tablenumber(1)", "table"

aL        diskin2   "fox.wav", 1, 0, 1          ; the live input
aR        =         aL
; aL,aR diskin2 "ClassicalGuitar.wav",1,0,1

aFollow   follow2   (aL+aR)*kPreGain, katt, krel
; aFollow pow aFollow,0.5
kRMS      downsamp  aFollow

; apply transfer function
aMap      table     aFollow, giTransferFunc, 1  ; read transfer function value
aDiff     =         1+(aMap-aFollow)            ; divergence from flat dynamic response
aDiff     pow       aDiff, ksense               ; raising to a power greater than 1 increases range of change: greater attenuation, greater amplification
aDiff     tone      aDiff, 1/ksmooth            ; smoothing. This is in addition to the attack and release parameters used in the follow2 opcode but may produce nicer smoothing. Reduce this value for greater smoothing, increase it for less.
aDynL     =         aL * aDiff                  ; apply dynamic change
aDynR     =         aR * aDiff
aMixL     ntrpol    aL, aDynL, kmix             ; dry / wet mix
aMixR     ntrpol    aR, aDynR, kmix
          outs      (aMixL*klev)*3.4, (aMixR*klev)*3.4 ; send audio to outputs

; DISPLAY
          if metro(ksmps*0.5)==1 then
kx        limit     kRMS, 0, 1                  ; limit x position
ky        table     kx, giTransferFunc, 1       ; derice y position (0 to 1)
Smsg      sprintfk  "pos(%d, %d)", 297+int(kx*80), 7+(80-int(ky*80)) ; create message string
          chnset    Smsg, "Dot"                 ; send message string to gentable widget
          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
