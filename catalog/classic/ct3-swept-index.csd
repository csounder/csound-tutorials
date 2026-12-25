<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-swept-index.csd: FM with a Swept Index
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; A Simple FM Instrument
; with swept modulation index

          instr     1
iamp      =         ampdbfs(p4)               ; p4=CARRIER AMPLITUDE IN dB
ifreq     =         p5                        ; p5=BASE FREQUENCY
icar      =         p6*ifreq                  ; p6=CARRIER FREQUENCY RATIO
imod      =         p7*ifreq                  ; p7=MODULATOR FREQUENCY RATIO
indx      =         ampdb(p8)                 ; p8=MODULATION INDEX
kind      linseg    0, p3*.5, indx, p3*.5, 0  ; SWEEPING MODULATION INDEX
amod      oscili    kind, imod, 1
kamp      linseg    0, p3*.01, iamp, p3*.98, iamp, p3*.01, 0
acar      oscili    kamp, icar+amod, 1
          outall    acar
          endin
</CsInstruments>
<CsScore>
; f1 defines a 2K (2048 point) sine wave using Gen10

f 1 0 2048 10 1

;     Start    Dur      Amp    Pitch Carrier  Mod    Peak
;     in Sec   in Sec   in Db  in Hz Ratio    Ratio  Index

i 1 0   2 -4 110 1 1 70
i 1 2.5 . -4 .   1 2 .
i 1 5   . -4 .   1 4 .
e
</CsScore>
</CsoundSynthesizer>
