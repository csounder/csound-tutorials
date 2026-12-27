<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; csm-resonator-that-listens.csd: COSMO: A Resonator That Listens
; Iain McCurdy and Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    resony2, a, akkikii
ain, kbf, kbw, inum0, ksep0, isepmode0, iscl xin
inum      =         inum0
ksep      =         ksep0
isepmode  =         isepmode0
; IF 'Octaves (Total)' MODE SELECTED...
          if isepmode==0 then
irescale  divz      inum, inum-1, 1            ; PREVENT ERROR IS NUMBER OF FILTERS = ZERO
ksep      =         ksep * irescale            ; RESCALE SEPARATION
; IF 'Hertz' MODE SELECTED...
          elseif isepmode==1 then
inum      =         inum + 1
ksep      =         inum
; IF 'Octaves (Adjacent)' MODE SELECTED...
          elseif isepmode==2 then
irescale  divz      inum, inum-1, 1            ; PREVENT ERROR IS NUMBER OF FILTERS = ZERO
ksep      =         ksep * irescale            ; RESCALE SEPARATION
ksep      =         ksep * (inum-1)            ; RESCALE SEPARATION INTERVAL ACCORDING TO THE NUMBER OF FILTERS CHOSEN
isepmode  =         0
          endif
aout      resony    ain, kbf, kbw, inum, ksep, isepmode, iscl, 0
          xout      aout
          endop
          opcode    ResonatorFollower, aa, aakkkkkkkk
kporttime linseg    0, 0.001, 0.005, 1, 0.005  ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
ainL, ainR, kbf0, kbw0, kgain0, knum0, ksep0, ksep20, ksepmode, kscl xin
kbf       =         kbf0
kbw       =         kbw0
kgain     =         kgain0
knum      =         knum0
ksep      =         ksep0
ksep2     =         ksep20
kbf       expcurve  kbf, 10
kbf       scale     kbf, 20000, 20

kbw       logcurve  kbw, 0.0001
kbw       scale     kbw, 1000, 0.01

kgain     scale     kgain, 1, 0.0001

knum      scale     knum, 80, 1

ksep      scale     ksep, 11, -11

ksep2     scale     ksep2, 48, -48

kbf       portk     kbf, kporttime             ; SMOOTH MOVEMENT OF SLIDER VARIABLE TO CREATE BASE FREQUENCY
; krms rms (ainL + ainR) * 0.5
; printk2 krms
afollow   follow2   (ainL + ainR) * 0.5, 0.1, 0.1
kfollow   downsamp  afollow
kbwmod    scale     kfollow, 0.8, 1.5
kbfmod    scale     kfollow, 100, 0
; kbfmod port kbfmod, 0.2
kbw       =         kbw * kbwmod
kbf       =         kbf + kbfmod
ksep      portk     ksep, kporttime            ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kSwitch   changed   kscl, knum, ksepmode       ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                    ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                      ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
isepmode  init      i(ksepmode)
inum      init      i(knum)
iscl      init      i(kscl)
; CALL resony2 UDO
aresL     resony2   ainL, kbf, kbw, inum, ksep, isepmode, iscl
aresR     resony2   ainR, kbf, kbw, inum, ksep, isepmode, iscl
          rireturn                             ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          xout      aresL * kgain, aresR * kgain ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkgain
          endop

          instr     1
kBase     init      0.35                       ; Base frequency, 0 to 1
kBand     init      0.75                       ; Bandwidth, 0 to 1
kGain     init      0.3                        ; Gain, 0 to 1
kNumber   init      0.12                       ; Number of filters, 0 to 1
kSpread   init      0.6                        ; Spread in octaves, 0 to 1
ain       diskin2   "fox.wav", 1, 0, 1         ; the live input
aL, aR    ResonatorFollower ain, ain, kBase, kBand, kGain, kNumber, kSpread, .5, 0, 1
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
