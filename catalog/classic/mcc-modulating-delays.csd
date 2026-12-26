<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-modulating-delays.csd: Delays That Drift
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    DelayIteration, aa, aakkkkkkkkkkkKiii
aL, aR, kMinTime, kMaxTime, kMinRate, kMaxRate, kMinFB, kMaxFB, kwidth, kMinTone, kMaxTone, kRvbAmt, kRvbTime, \
                      kdamping, ispread, icount, ilayers xin

kdel      rspline   kMinTime, kMaxTime, kMinRate, kMaxRate
kdel      limit     kdel, 0.001, 10
adel      interp    kdel
kFB       rspline   kMinFB, kMaxFB, kMinRate, kMaxRate
kFB       limit     kFB, 0, 1

iMaxDel   =         10
iws       =         4
aout1, aout2 init      0

ktone     rspline   kMinTone, kMaxTone, kMinRate, kMaxRate
ktone     =         cpsoct(ktone)

idelOS    random    0, ispread

abuf      delayr    iMaxDel+idelOS
aout1     deltap3   adel+idelOS
arvb      nreverb   aout1, kRvbTime, kdamping
aout1     =         aout1 + arvb*kRvbAmt
aout1     dcblock2  aout1
aout1     tone      aout1, ktone
          delayw    aL + aout1*kFB

abuf      delayr    iMaxDel+idelOS
aout2     deltap3   adel+idelOS
arvb      nreverb   aout2, kRvbTime, kdamping
aout2     =         aout2 + arvb*kRvbAmt
aout2     dcblock2  aout2
aout2     tone      aout2, ktone
          delayw    aR + aout2*kFB

kpan      rspline   0.5-kwidth, 0.5+kwidth, kMinRate, kMaxRate
kpan      limit     kpan, 0, 1
apan      interp    kpan
aout1     =         aout1*(1-apan)
aout2     =         aout2*(apan)
amix1, amix2 init      0

amix1     =         0
amix2     =         0

          if icount<ilayers then
amix1, amix2 DelayIteration aL, aR, kMinTime, kMaxTime, kMinRate, kMaxRate, kMinFB, kMaxFB, kwidth, kMinTone, \
                      kMaxTone, kRvbAmt, kRvbTime, kdamping, ispread, icount+1, ilayers
          endif

          xout      aout1+amix1, aout2+amix2
          endop

          opcode    SwitchPort, k, kki
kin, kupport, idnport xin
kold      init      0
kporttime =         (kin<kold?idnport : kupport)
kout      portk     kin, kporttime
kold      =         kout
          xout      kout
          endop

          instr     1
kporttime linseg    0, 0.001, 1
aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
; aL,aR diskin2 "SynthPad.wav",1,0,1
; aL diskin2 "loop.wav",1,0,1
; aR = aL

kMinTime  =         1        ; Minimum: Time, 0.001 to 10
kMaxTime  =         1        ; Maximum: Time, 0.001 to 10
kMinTime  portk     kMinTime, kMinTime
kMaxTime  portk     kMaxTime, kMaxTime
kspread   init      1        ; Spread, 0 to 4
kMinRate  init      1        ; Minimum: Rate, 0.001 to 10
kMaxRate  init      1        ; Maximum: Rate, 0.001 to 10
kMinFB    init      0.95     ; Minimum: Feedback, 0 to 0.999
kMaxFB    init      0.95     ; Maximum: Feedback, 0 to 0.999
kwidth    init      0.5      ; Pan width, 0 to 0.5
kMinTone  init      11       ; Minimum: Tone, 4 to 14
kMaxTone  init      11       ; Maximum: Tone, 4 to 14
kres      chnget    "res"
klayers   init      1        ; Layers, 1 to 22

kdry      init      0        ; Dry, 0 to 4
kwet      init      1        ; Wet, 0 to 4
kGateActive init      1      ; GateActive
kOnThreshold init      0.05  ; On threshold, 0 to 1
kOffThreshold init      0.01 ; Off threshold, 0 to 1
kRiseTime init      1        ; Rise time, 0 to 10
kRelTime  init      0.01     ; Release time, 0 to 10

kRvbAmt   init      0.06     ; Amount, 0 to 0.2
kRvbTime  init      7        ; Time, 0.01 to 10
kdamping  init      0.5      ; Damping, 0 to 1

; GATE
          if kGateActive=1 then
krms      rms       (aL+aR)*0.5
kthreshold init      i(kOnThreshold)
kon       =         1
koff      =         0
          if krms>kthreshold then
kgate     =         1
kthreshold =         kOnThreshold
          chnset    koff, "gating"
          else
kgate     =         0
kthreshold =         kOffThreshold
          chnset    kon, "gating"
          endif
kgate     SwitchPort kgate, kRiseTime, 0.1
kgate     expcurve  kgate, 8
agate     interp    kgate
aL        =         aL * agate
aR        =         aR * agate
          endif
ktrig     trigger   kGateActive, 0.5, 1
          if ktrig=1 then
          chnset    koff, "gating"
          endif

; REINITIALISING
ktrig     changed   klayers, kspread
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:

; CALL THE UDO
aout1, aout2 DelayIteration aL, aR, kMinTime, kMaxTime, kMinRate, kMaxRate, kMinFB, kMaxFB, kwidth, kMinTone, \
                      kMaxTone, kRvbAmt, kRvbTime, kdamping, i(kspread), 1, i(klayers)
          rireturn

          outs      ((aout1 * kwet) + (aL * kdry))*3.9, ((aout2 * kwet) + (aR * kdry))*3.9
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
