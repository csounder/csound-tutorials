<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-sampler-keyboard.csd: A Sampler in Three Lines
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         .305*p5/127
ifqc      =         cpsmidinn(p4)

asamp1    loscil3   iamp, ifqc, 1, cpsmidinn(60)  ; middle C
          outs      asamp1, asamp1
          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "brassLoop.aif" 0 4 0
; f1 0 0 1 "pianoLoop.aif" 0 4 0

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
