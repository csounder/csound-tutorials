<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-analog-rezzy.csd: Analog Rezzy Synth
; Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; <Header>
; Designer: Hans Mikelson
; Email:
; Name: analogfilt1
; Description: Analog Rezzy Synth featuring 'moogvcf' opcode
; Channels: 2
; instrs: 2
; Type:Synthesis
; Instrument: Synth
; Method: subtractive
; Opcodes: vco, moogvcf
; Samples: no
; Files: no
; MIDI: no
; AudioIn: no
; GUI: no
; Rating: 6
; Other: freq, amp and bandwith are set with tables
; </Header>

; Analog sounding filters
; coded by Hans Mikelson May 2000

; Analog sounding filter?
          instr     10

idur      =         p3          ; Duration
iamp      =         p4          ; Amplitude
ifqc      =         cpspch(p5)  ; Pitch
ipanl     =         sqrt(p6)    ; Pan left
ipanr     =         sqrt(1-p6)  ; Pan right
iq        =         p7          ; Q
iq2       =         1.25-p7     ; BW
ifco      =         p8          ; Cut-off frequency
iotf      =         p9          ; Overtone frequency table
iota      =         p10         ; Overtone amplitude table
iotbw     =         p11         ; Overtone bandwidth table
iwave     =         p12         ; Waveform

kdclk     linseg    0, .002, 1, idur-.004, 1, .002, 0
kfcoe     linseg    .5, .1*idur, 1, .2*idur, .7, .6*idur, .6, .1*idur, .5

asqr      vco       1, ifqc, iwave, 1, 1, 1

iotf1     table     0, iotf
iotf2     table     1, iotf
iotf3     table     2, iotf
iotf4     table     3, iotf

iota1     table     0, iota
iota2     table     1, iota
iota3     table     2, iota
iota4     table     3, iota

iotb1     table     0, iotbw
iotb2     table     1, iotbw
iotb3     table     2, iotbw
iotb4     table     3, iotbw

kfco1     =         ifco*kfcoe*iotf1
kfco2     =         ifco*kfcoe*iotf2
kfco3     =         ifco*kfcoe*iotf3
kfco4     =         ifco*kfcoe*iotf4

aflt1     moogvcf   asqr, kfco1, iq

          if (kfco2>sr/2) kgoto next3
aflt2     butbp     asqr, kfco2, kfco2*iq2*iotb2
aoutl     =         aflt1*iota1+aflt2*iota2

          if (kfco3>sr/2) kgoto next3
aflt3     butbp     asqr, kfco3, kfco3*iq2*iotb3
aoutl     =         aoutl+aflt3*iota3

          if (kfco4>sr/2) kgoto next3
aflt4     butbp     asqr, kfco4, kfco4*iq2*iotb4
aoutl     =         aoutl+aflt4*iota4

next3:

aoutl     =         aoutl*kdclk*iamp
aoutr     =         aoutl
          outs      (aoutl*ipanl)/32768, (aoutr*ipanr)/32768

          endin

; Analog sounding filter?
          instr     11

idur      =         p3          ; Duration
iamp      =         p4          ; Amplitude
ifqc      =         cpspch(p5)  ; Pitch
ipanl     =         sqrt(p6)    ; Pan left
ipanr     =         sqrt(1-p6)  ; Pan right
iq        =         p7          ; Q
iq2       =         1.25-p7     ; BW
ifco      =         p8          ; Cut-off frequency
iotf      =         p9          ; Overtone frequency table
iota      =         p10         ; Overtone amplitude table
iotbw     =         p11         ; Overtone bandwidth table
iwave     =         p12         ; Waveform

kdclk     linseg    0, .002, 1, idur-.004, 1, .002, 0
kfcoe     linseg    .5, .1*idur, 1, .2*idur, .7, .6*idur, .6, .1*idur, .5

iotf1     table     0, iotf
iotf2     table     1, iotf
iotf3     table     2, iotf
iotf4     table     3, iotf

iota1     table     0, iota
iota2     table     1, iota
iota3     table     2, iota
iota4     table     3, iota

iotb1     table     0, iotbw
iotb2     table     1, iotbw
iotb3     table     2, iotbw
iotb4     table     3, iotbw

kfco1     =         ifco*kfcoe*iotf1
kfco2     =         ifco*kfcoe*iotf2
kfco3     =         ifco*kfcoe*iotf3
kfco4     =         ifco*kfcoe*iotf4

asqr      vco       1, ifqc, iwave, 1, 1, 1
aflt1     moogvcf   asqr, kfco1, iq

          if (kfco2>sr/2) kgoto next3
aflt2     butbp     asqr/iq2/3, kfco2, kfco2^iq2*iotb2
aoutl     =         aflt1*iota1+aflt2*iota2

          if (kfco3>sr/2) kgoto next3
aflt3     butbp     asqr/iq2/3, kfco3, kfco3^iq2*iotb3
aoutl     =         aoutl+aflt3*iota3

          if (kfco4>sr/2) kgoto next3
aflt4     butbp     asqr/iq2/3, kfco4, kfco4^iq2*iotb4
aoutl     =         aoutl+aflt4*iota4

next3:

aoutl     =         aoutl*kdclk*iamp
aoutr     =         aoutl
          outs      (aoutl*ipanl)/32768, (aoutr*ipanr)/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1

f 10 0 4 -2 1 2 3 4
f 11 0 4 -2 1 1 1 1
f 12 0 4 -2 1 1 1 1

;    Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  30000 7.00  .5  .85 1000 10  11  12   1
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 30000 7.00 .5 .80 2000 10 11 12 1
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .
s

f 10 0 4 -2 1 2 3 4  ; Frequency
f 11 0 4 -2 1 1 1 1  ; Amplitude
f 12 0 4 -2 8 16 32 64  ; Bandwidth

;    Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  30000 7.00  .5  .85 1000 10  11  12   1
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 30000 7.00 .5 .80 2000 10 11 12 1
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .

s

f 10 0 4 -2 1 .5 1.5 6  ; Frequency
f 11 0 4 -2 1 1 1 1  ; Amplitude
f 12 0 4 -2 8 16 32 64  ; Bandwidth

;    Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  20000 7.00  .5  .85 1000 10  11  12   2
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 20000 7.00 .5 .80 2000 10 11 12 2
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .
s

f 10 0 4 -2 1 2 3 4  ; Frequency
f 11 0 4 -5 1 4 10  ; Amplitude
f 12 0 4 -5 1 4 200  ; Bandwidth

;    Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 11 0   .2  10000 7.00  .5  .85 1000 10  11  12   2
i 11 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 11 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 11 0 .2 10000 7.00 .5 .80 2000 10 11 12 1
i 11 + .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.07 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . .  .     7.00 .5 <   2000 .  .  .  .
i 11 . 1  .     7.05 .5 1.2 2000 .  .  .  .

s
f 10 0 4 -2 1 2 3 4
f 11 0 4 -2 1 1 1 1
f 12 0 4 -2 1 1 1 1

;    Sta Dur Amp   Pitch Pan Q   Fco  OTF OTA OTBW Wave
i 10 0   .2  30000 7.00  .5  .85 1000 10  11  12   1
i 10 +   .   .     7.00  .5  .85 2000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 3000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 4000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 5000 .   .   .    .
i 10 .   .   .     7.00  .5  .85 6000 .   .   .    .
s

i 10 0 .2 30000 7.00 .5 .80 2000 10 11 12 2
i 10 + .  .     7.00 .5 <   2000 .  .  .  .
i 10 . .  .     7.07 .5 <   2000 .  .  .  .
i 10 . .  .     7.00 .5 <   2000 .  .  .  .
i 10 . .  .     7.00 .5 <   2000 .  .  .  .
i 10 . 1  .     7.05 .5 1.2 2000 .  .  .  .
</CsScore>
</CsoundSynthesizer>
