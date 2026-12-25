<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-akbari-pvs-ratios.csd: Scale One Spectrum by Many Ratios
; David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifn1     ftgen     1, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923

          instr     1  ; pvscale freq ratio test

; init

iscl      =         p4

; synth

a1        oscili    4200, 440, 1
a2        oscili    4200, 440, 1

kenv      expon     1, p3, .1

a1        =         a1*kenv
a2        =         a2*kenv

f1        pvsanal   a1, 1024, 256, 1024, 1
f2        pvsanal   a2, 1024, 256, 1024, 1

fscl      pvscale   f1, iscl
fscr      pvscale   f2, iscl

a3        pvsynth   fscl
a4        pvsynth   fscr

          outs      a3/6302, a4/6302

          endin
</CsInstruments>
<CsScore>
; going up

i 1 0 3 1.000000  ; original
s

i 1 0 3 1.059463  ; +1 semi
s

i 1 0 3 1.122462  ; +2 semi
s

i 1 0 3 1.189207  ; +3 semi
s

i 1 0 3 1.259921  ; +4 semi
s

i 1 0 3 1.334839  ; +5 semi
s

i 1 0 3 1.414213  ; +6 semi
s

i 1 0 3 1.498307  ; +7 semi
s

i 1 0 3 1.587401  ; +8 semi
s

i 1 0 3 1.681792  ; +9 semi
s

i 1 0 3 1.781797  ; +10 semi
s

i 1 0 3 1.887748  ; +11 semi
s

i 1 0 3 2.000000  ; +12 semi
s

; coming down

i 1 0 3 1
</CsScore>
</CsoundSynthesizer>
