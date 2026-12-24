<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-final2.csd: Madness
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; madness.orc
          instr     1

; foscili   xamp,kcps,kcar,kmod,kndx,ifn[,iphs]

; CARRIER
; p4        =         pitch class
; p5        =         start amplitude
; p6        =         end amplitude

; MODULATOR
; p7        =         starting ratio
; p8        =         ending ratio
; p9        =         starting mod index
; p10       =         ending mod index

; PAN/AMPMOD CONTROL

inote     =         cpspch(p4)

kcarenv   expon     p5, p3, p6
kmodfreq  line      p7, p3, p8
kmodindx  expon     p9, p3, p10
amadness  foscili   kcarenv, inote, 1, kmodfreq, kmodindx, 1

kpanfreq  line      1, p3, 100

apanctrl1 oscili    .5, kpanfreq, 1, .707106  ; START OSCILI FROM 45¡ PHASE POINT IN WAVETABLE
apanoff   =         apanctrl1 + .5            ; DO NOT ALLOW NEGATIVE PHASE

          outs      amadness * apanoff, amadness * (1 - apanoff)
          endin
</CsInstruments>
<CsScore>
; final2.sco

f 1 0 16384 10 1

;  foscili  xamp,kcps,kcar,kmod,kndx,ifn[,iphs]

; CARRIER
; p4 = PITCH CLASS
; p5 = START AMPLITUDE
; p6 = END AMPLITUDE

; MODULATOR
; p7 = STARTING RATIO
; p8 = ENDING RATIO
; p9 = STARTING MOD INDEX
; p10 = ENDING MOD INDEX

;   p2   p3 p4 p5   p6   p7 p8 p9  p10
i 1 0    15 8  .854 .256 1  1  3   200
i 1 15.2 15 8  .854 .256 1  1  200 3
e
</CsScore>
</CsoundSynthesizer>
