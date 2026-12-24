<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-burble.csd: Burble
; Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: MARK NEWTON
; INSTRUMENT: BURBLE.ORC
          instr     1

k1        init      1                            ; SET INITIAL VALUES FOR THE CELLS
k2        init      0
k3        init      1
k4        init      1
k5        init      1
k6        init      0
k7        init      0
k8        init      1

k1        =         1-sqrt(abs(k8+k2-1))         ; DERIVE NEXT VALUES FOR THE CELLS
k2        =         1-sqrt(abs(k1+k3-1))         ; AT THE K-RATE
k3        =         1-sqrt(abs(k2+k4-1))
k4        =         1-sqrt(abs(k3+k5-1))
k5        =         1-sqrt(abs(k4+k6-1))
k6        =         1-sqrt(abs(k5+k7-1))
k7        =         1-sqrt(abs(k6+k8-1))
k8        =         1-sqrt(abs(k7+k1-1))

aa        foscil    1.27*k1, 440*(k2+k3+k4), 1, 0.5*(k1+k2+k3), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
ab        foscil    .952*k2, 440*(k3+k4+k5), 1, 0.6*(k2+k3+k4), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
ac        foscil    1.11*k3, 440*(k4+k5+k6), 1, 0.7*(k3+k4+k5), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
ad        foscil    1.43*k4, 440*(k5+k6+k7), 1, 0.8*(k4+k5+k6), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
ae        foscil    1.02*k5, 440*(k6+k7+k8), 1, 0.9*(k5+k6+k7), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
af        foscil    1.05*k6, 440*(k7+k8+k1), 1, 1.0*(k6+k7+k8), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
ag        foscil    1.17*k7, 440*(k8+k1+k2), 1, 1.1*(k7+k8+k1), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1
ah        foscil    1.19*k8, 440*(k1+k2+k3), 1, 1.2*(k8+k1+k2), (k1+k2+k3+k4+k5+k6+k7+k8+0.1)/8, 1

          outall    (aa+ab+ac+ad+ae+af+ag+ah)/8  ; OUTPUT SUM OF ALL FOSCIL GENERATORS

          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: MARK NEWTON
; SCORE FOR: BURBLE.ORC
f 1 0 4096 10 1
i 1 0 6
e
</CsScore>
</CsoundSynthesizer>
