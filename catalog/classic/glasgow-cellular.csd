<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-cellular.csd: Cellular
; Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Centre for Music Technology - Glasgow University
; Software Synthesis and Composition Systems
; Tutor: Dr Miranda
; Student Name: Mark Newton
; Instrument: cellular.orc
          instr     1

i1a       init      p6                                   ; GET INITAL VALUES FOR THE CELLS
i1b       init      p7                                   ; FROM p-FIELDS p6,p7,p8,p9,p10,
i1c       init      p8                                   ; p11,p12 and p13
i1d       init      p9
i1e       init      p10
i1f       init      p11
i1g       init      p12
i1h       init      p13

i2a       =         1-sqrt(abs(i1h+i1b-1))               ; DERIVE VALUES FOR NEXT SET OF CELLS
i2b       =         1-sqrt(abs(i1a+i1c-1))
i2c       =         1-sqrt(abs(i1b+i1d-1))
i2d       =         1-sqrt(abs(i1c+i1e-1))
i2e       =         1-sqrt(abs(i1d+i1f-1))
i2f       =         1-sqrt(abs(i1e+i1g-1))
i2g       =         1-sqrt(abs(i1f+i1h-1))
i2h       =         1-sqrt(abs(i1g+i1a-1))

i3a       =         1-sqrt(abs(i2h+i2b-1))               ; DERIVE VALUES FOR NEXT SET OF CELLS
i3b       =         1-sqrt(abs(i2a+i2c-1))
i3c       =         1-sqrt(abs(i2b+i2d-1))
i3d       =         1-sqrt(abs(i2c+i2e-1))
i3e       =         1-sqrt(abs(i2d+i2f-1))
i3f       =         1-sqrt(abs(i2e+i2g-1))
i3g       =         1-sqrt(abs(i2f+i2h-1))
i3h       =         1-sqrt(abs(i2g+i2a-1))

i4a       =         1-sqrt(abs(i3h+i3b-1))               ; DERIVE VALUES FOR NEXT SET OF CELLS
i4b       =         1-sqrt(abs(i3a+i3c-1))
i4c       =         1-sqrt(abs(i3b+i3d-1))
i4d       =         1-sqrt(abs(i3c+i3e-1))
i4e       =         1-sqrt(abs(i3d+i3f-1))
i4f       =         1-sqrt(abs(i3e+i3g-1))
i4g       =         1-sqrt(abs(i3f+i3h-1))
i4h       =         1-sqrt(abs(i3g+i3a-1))

i5a       =         1-sqrt(abs(i4h+i4b-1))               ; DERIVE VALUES FOR NEXT SET OF CELLS
i5b       =         1-sqrt(abs(i4a+i4c-1))
i5c       =         1-sqrt(abs(i4b+i4d-1))
i5d       =         1-sqrt(abs(i4c+i4e-1))
i5e       =         1-sqrt(abs(i4d+i4f-1))
i5f       =         1-sqrt(abs(i4e+i4g-1))
i5g       =         1-sqrt(abs(i4f+i4h-1))
i5h       =         1-sqrt(abs(i4g+i4a-1))

i1tot     =         (i1a+i1b+i1c+i1d+i1e+i1f+i1g+i1h)/8  ; CALCULATE AVERAGE SUMS OF
i2tot     =         (i2a+i2b+i2c+i2d+i2e+i2f+i2g+i2h)/8  ; ALL THE CELLS AT EACH
i3tot     =         (i3a+i3b+i3c+i3d+i3e+i3f+i3g+i3h)/8  ; STAGE IN THE EVOLUTION
i4tot     =         (i4a+i4b+i4c+i4d+i4e+i4f+i4g+i4h)/8  ; PROCESS
i5tot     =         (i5a+i5b+i5c+i5d+i5e+i5f+i5g+i5h)/8

kenv1     linseg    0, p3*0.2, i1tot, p3*0.2, i2tot, p3*0.1, i3tot, p3*0.2, i4tot, p3*0.2, i5tot, p3*0.1, 0

; THE ENVELOPE FOR THE INDEX OF MODULATION IS DERIVED FROM THE AVERAGE SUMS OF THE CELLS AT EACH STAGE

kamp1     linseg    0, p3*0.2, i1a, p3*0.1, i2a, p3*0.2, i3a, p3*0.2, i4a, p3*0.1, i5a, p3*0.2, 0
kamp2     linseg    0, p3*0.2, i1b, p3*0.1, i2b, p3*0.2, i3b, p3*0.2, i4b, p3*0.1, i5b, p3*0.2, 0
kamp3     linseg    0, p3*0.2, i1c, p3*0.1, i2c, p3*0.2, i3c, p3*0.2, i4c, p3*0.1, i5c, p3*0.2, 0
kamp4     linseg    0, p3*0.2, i1d, p3*0.1, i2d, p3*0.2, i3d, p3*0.2, i4d, p3*0.1, i5d, p3*0.2, 0
kamp5     linseg    0, p3*0.2, i1e, p3*0.1, i2e, p3*0.2, i3e, p3*0.2, i4e, p3*0.1, i5e, p3*0.2, 0
kamp6     linseg    0, p3*0.2, i1f, p3*0.1, i2f, p3*0.2, i3f, p3*0.2, i4f, p3*0.1, i5f, p3*0.2, 0
kamp7     linseg    0, p3*0.2, i1g, p3*0.1, i2g, p3*0.2, i3g, p3*0.2, i4g, p3*0.1, i5g, p3*0.2, 0
kamp8     linseg    0, p3*0.2, i1h, p3*0.1, i2h, p3*0.2, i3h, p3*0.2, i4h, p3*0.1, i5h, p3*0.2, 0

; ENVELOPES FOR THE AMPLITUDES AND MODULATION FREQUENCIES OF THE FOSCIL GENERATORS

aa        foscil    p4*kamp3, p5, kamp1, kamp2*0.5, kenv1, 1
ab        foscil    p4*kamp4, p5, kamp2, kamp3*0.6, kenv1, 1
ac        foscil    p4*kamp5, p5, kamp3, kamp4*0.7, kenv1, 1
ad        foscil    p4*kamp6, p5, kamp4, kamp5*0.8, kenv1, 1
ae        foscil    p4*kamp7, p5, kamp5, kamp6*0.9, kenv1, 1
af        foscil    p4*kamp8, p5, kamp6, kamp7*1.0, kenv1, 1
ag        foscil    p4*kamp1, p5, kamp7, kamp8*1.1, kenv1, 1
ah        foscil    p4*kamp2, p5, kamp8, kamp1*1.2, kenv1, 1

          outall    (aa+ab+ac+ad+ae+af+ag+ah)/8          ; OUTPUT SUM OF ALL OSCILLATORS

          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: MARK NEWTON
; SCORE FOR: CELLULAR.ORC
f 1 0 4096 10 1
; pfields:
; p4 = amplitude
; p5 = frequency
; p6 = cell1
; p7 = cell2
; p8 = cell3
; p9 = cell4
; p10 = cell5
; p11 = cell6
; p12 = cell7
; p13 = cell8
i 1 0 20 .488 332 1 0 0 1 0 1 0 1
e
</CsScore>
</CsoundSynthesizer>
