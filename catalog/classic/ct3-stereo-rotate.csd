<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-stereo-rotate.csd: Rotate the Stereo Image
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    stereoMS, aa, aa

aleft, aright xin

ifac      =         .5 * sqrt(2)
aout1     =         ifac * (aleft + aright)
aout2     =         ifac * (aleft - aright)

          xout      aout1, aout2

          endop

          opcode    stereoRotate, aa, aak

ainl, ainr, ktheta xin

; constants
ipi       =         3.1416
iradfac   =         ipi/180

; compute coeffs
ktheta    =         iradfac*ktheta
kstheta   =         sin(ktheta)
kctheta   =         cos(ktheta)

; Matrix L/R to M/S
ainm, ains stereoMS  ainl, ainr

; Do Rotate
aimagm    =         kctheta*ainm - kstheta*ains
aimags    =         kstheta*ainm + kctheta*ains

; Matrix back    to      L/R
aoutl, aoutr stereoMS  aimagm, aimags

          xout      aoutl, aoutr

          endop

          instr     1

; ainl, ainr ins
ain       soundin   "808loopMono.wav"
ainr      soundin   "808loopMono.wav"
aoutl, aoutr stereoRotate ain, ainr, -45  ; rotate 45 degrees to the left
          outs      aoutl*.6, aoutr*.6

          endin
</CsInstruments>
<CsScore>
i 1 0 9.6
</CsScore>
</CsoundSynthesizer>
