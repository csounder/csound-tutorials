<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-dorian-gray.csd: Dorian Gray
; Anthony M. Kozar Jr. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idb       =         p5/127 * 90                         ; rescale MIDI velocity to 90db
iamp      =         ampdb(idb)
ipitch    =         (p4+32)/12                          ; convert Midi notenum to pitch
kctrl     linseg    0, p3/3, iamp, p3/3, iamp, p3/3, 0  ; amplitude envelope (double length & slow attack)
afund     oscil     kctrl, cpsoct(ipitch), 1            ; audio oscillator
acel1     oscil     kctrl, cpsoct(ipitch - .008), 1     ; audio oscillator - flat
acel2     oscil     kctrl, cpsoct(ipitch + .012), 1     ; audio oscillator - sharp
asig      =         afund + acel1 + acel2
kpan      =         (ipitch - 4)                        ; spread notes across stereo field
asig1, asig2, a3, a4 pan       asig, kpan, 1, 2, 1      ; function table 2 holds panning characteristics
          outs      asig1/3682, asig2/3682              ; send signal to stereo channel
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .33 .25 .20 .167 .143 .125 .111  ; first 8 harm of a saw wave
f 2 0 8193 7 -1 8193 1  ; linear amp char for pan
t 0.000 60.000

i 1 0      4     26 53
i 1 2.3    4     33 91
i 1 4.2    4     41 93
i 1 8.2    4     48 81
i 1 9.9    4     38 97
i 1 12.765 4     26 52
i 1 13     4     52 55
i 1 13.8   4     50 71
i 1 14.183 4     48 87
i 1 14.4   4     64 52
i 1 15.598 4     33 66
i 1 17.9   4     65 81
i 1 19.112 4     41 63
i 1 20.167 4     48 78
i 1 20.385 4     64 69
i 1 20.865 4.004 38 96
i 1 21.785 4.004 52 73
i 1 22.702 4     57 93
i 1 25.483 4.004 65 54
i 1 25.533 4.004 26 85
i 1 26.004 4.004 55 96
i 1 26.154 4.004 48 93
i 1 26.373 4.004 64 53
i 1 26.898 4.004 50 50
i 1 28.902 4     33 78
i 1 29.706 4     71 82
i 1 30.577 4     52 60
i 1 30.606 4     72 86
i 1 31.833 4.004 38 97
i 1 32.138 4.004 48 57
i 1 32.358 4.004 64 64
i 1 33.069 4.004 65 52
i 1 33.892 4.004 57 95
i 1 34.031 4.004 41 71
i 1 34.871 4     71 93
i 1 34.908 4     74 69
i 1 38.123 4     48 71
i 1 38.302 4     26 93
i 1 38.344 4     64 78
i 1 38.602 4     55 64
i 1 39.308 4     81 97
i 1 39.362 4     52 71
</CsScore>
</CsoundSynthesizer>
