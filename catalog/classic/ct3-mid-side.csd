<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-mid-side.csd: Middle and Side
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

          instr     1

; ainl, ainr ins   ; input signal
ainl, ainr soundin   "hamlet-stereo.aif"
amid, aside stereoMS  ainl, ainr        ; convert to ms
aoutl, aoutr stereoMS  amid, aside*.25  ; and back to l/r but with reduced side
          outs      aoutl, aoutr

          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
