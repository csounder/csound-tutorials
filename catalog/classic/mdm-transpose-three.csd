<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-transpose-three.csd: Four Oscillators on Two Wheels
; Gabriel Maldonado. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ifreq     =         cpsmidinn(p4)
iamp      =         .0854*p5/127
ioct      =         16                         ; 4 OCTAVES TRANSPOSITION FACTOR
ioneup3   =         1/3
itwoup3   =         2/3

kfratio   midic14   1, 2, 1/ioct-1, ioct-1, 2  ; MOD.WHEEL CONTROLS MSB AND
; BREATH CON. CONTROLS LSB
; TRANPOSITION RANGE: -4 UP TO +4 OCTAVES
ifreq1    =         ifreq                      ; BASE FREQ
kfreq2    =         ifreq*(1+kfratio*ioneup3)  ; FREQ TRANSPOSED 1/3 OF KFRATIO
kfreq3    =         ifreq*(1+kfratio*itwoup3)  ; FREQ TRANSPOSED 2/3 OF KFRATIO
kfreq4    =         ifreq*(1+kfratio)          ; FREQ TRANSPOSED 3/3 OF KFRATIO
a1        oscili    iamp, ifreq1, 1            ; 1ST OSCIL WITH BASE FREQ
a2        oscili    iamp, kfreq2, 1            ; 2ND OSCIL IS TRANSPOSED 1/3 OF KRATIO
a3        oscili    iamp, kfreq3, 1            ; 3RD OSCIL IS TRANSPOSED 2/3 OF KRATIO
a4        oscili    iamp, kfreq4, 1            ; 4TH OSCIL IS TRANSPOSED BY KFRATIO AMOUNT
          outall    a1+a2+a3+a4

          endin
</CsInstruments>
<CsScore>
; Simple use of midic14 controlling oscili frequency
; Use table indexing for best covering of slider-center range
f 1 0 512 10 1  ; SINE TABLE

;  table indexed by midic14 from 1/16    to   1    to   16
f 2 0 513 7 0.0625 256 1 256 16

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
