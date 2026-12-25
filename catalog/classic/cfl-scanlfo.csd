<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-scanlfo.csd: ScanLFO
; Christopher Saunders. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;;                  SCANLFO
; ;;      Max4Live Control Effect
; ;;       8-1-12
; ;;     Scan4LiveLFO.csd
; ;;         for Csound~ & Max For Live
; ;;          by Christopher Saunders
; ;;           www.tophersaunders.com
; ;;             for Csound4Live
; ;;            www.csound4live.com
; ;; FONT: Courier NEW
; ;; SIZE: 14
; ;; TAB WIDTH: 40
; ;; LINE ENDING MODE : UNIX
; ;; Key Opcodes:
; ;; SCANTABLE - Matt Gilliard
; ;; CHNSET - Istvan Varga
; ;;; Thanks to Takahiko Tsuchiya for help with the Live API

gkLFO_Hz  init      4                   ; Frequency, 0.01 to 20
          seed      0

; ;S4L.h
; MACRO's

; Voicestealing instrument

; ;UDOs

; tuningBlock
; usage
; kfrq1, kfrq2 tuningBlock, ksemi, kcenttmp, kdetune, kpoff , kpdec

          opcode    tuningBlock, kk, kkkkk

ksemi, kcenttmp, kdetune, kpoff, kpdec xin

kbend     init      0
imidinn   =         p4

kcent     =         kcenttmp * 0.01

kfrq1     =         cpsmidinn(imidinn + ksemi + kcenttmp + kbend)
kfrqdif   =         cpsmidinn((imidinn + ksemi + kcent + kbend + kpoff ) - (imidinn + ksemi + kcent + kbend))
kfrq2     =         cpsmidinn(imidinn + ksemi + kcenttmp + kdetune + kbend)

ipatt     =         .001
ipdec     =         i (kpdec)
ipsus     =         .001
iprel     =         .001
kpe       madsr     ipatt, ipdec, ipsus, iprel
kpenv     =         kfrq1 + kpe*kfrqdif
kpenv2    =         kfrq2 + kpe*kfrqdif

          xout      kpenv, kpenv2

          endop

; smartBalance
; usage
; aout smartBalance, a1, a2, katt

          opcode    smartBalance, a, aak

a1, a2, katt xin
iatt      =         i(katt)

a1        dcblock   a1
ab        balance   a1, a2
amix      linseg    .001, iatt+.0000001, 1, 1, 1
aout      =         ab*(amix) + a1*(1-amix)

          xout      aout

          endop

; makeRate
; usage
; irate makeRate, imidinn, krate

          opcode    makeRate, i, ik
imidinn, krate xin
          if imidinn > 84 then
irate     =         i(krate)            ;
          else
ifrq1     =         cpsmidinn( imidinn )
irate     =         1/ifrq1
          endif

          xout      irate

          endop

; stereoPolyphony
; usage
; aL, aR stereoPolyphony, a1, a2, gicount,kmode

          opcode    stereoPolyphony, aa, aaik

a1, a2, gicount, kmode xin

          if (kmode == 1) then

icnt      =         gicount % 2

iactive   active    1

          if (iactive > 1.) then

          if (icnt == 1) then           ; Right

aL        =         a1*.5
aR        =         0

          else                          ; Left

aR        =         a1*.5
aL        =         0

          endif

          else                          ; Center

aL        =         a1
aR        =         a2

          endif

          else
aL        =         a1
aR        =         a2

          endif

gicount   =         gicount + 1

          xout      aL, aR

          endop

          chn_k     "kLFOout", 2
          chn_k     "kLFOout2", 2

giInitPosition ftgen     1, 0, 128, 10, 1
giMassProfile ftgen     2, 0, 128, -7, 1, 128, 1
giStiffnessProfile ftgen     3, 0, 128, -7, 0, 64, 100, 64, 0
giDampingProfile ftgen     4, 0, 128, -7, 1, 128, 1
giVelocityProfile ftgen     5, 0, 128, -7, 0, 128, 0

          turnon    10
          instr     1999                ; the end
          event_i   "e", 0, 8
          endin

          instr     10
kswitch   init      1                   ; Enable, 0 to 1
          if kswitch == 1 then
          turnon    2
          endif
          endin

          instr     2

aLFO      scantable 1, gkLFO_Hz, giInitPosition, giMassProfile, giStiffnessProfile, giDampingProfile, giVelocityProfile
; aLFO butlp aLFO , 4
; aLFO dcblock2 aLFO

kLFOout   downsamp  aLFO

          chnset    kLFOout, "kLFOout"

          endin

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

          outs      aL*.85, aR*.85

          endin

          turnon    1
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 10 0   0.57 48 100
i 10 0.6 0.57 55 80
i 10 1.2 0.57 60 90
i 10 1.8 0.57 63 85
i 10 2.4 0.57 67 95
i 10 3   0.57 72 110
i 10 3.6 0.57 70 90
i 10 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
