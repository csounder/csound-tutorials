<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-controllers-many.csd: Many Controllers, Many Notes
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giCos     ftgen     0, 0, 2^12, 11, 1   ; a cosine wave

          instr     1
iNum      =         p4                  ; read in midi note number
iAmp      =         0.1*p5/127          ; read in note velocity - range 0 to 0.2
kVol      =         1                   ; controller 1, 0 to 1
kPortTime linseg    0, 0.001, 0.01      ; create a value that quickly ramps up to 0.01
kVol      portk     kVol, kPortTime     ; create filtered version of kVol
aVol      interp    kVol                ; create an a-rate version of kVol.
iRange    =         2                   ; pitch bend range in semitones
iMin      =         0                   ; equilibrium position
kPchBnd   =         0                   ; pitch bend in semitones (range -2 to 2)
kPchBnd   portk     kPchBnd, kPortTime  ; create a filtered version of kPchBnd
aEnv      linsegr   0, 0.005, 1, 0.1, 0 ; amplitude envelope with release stage
kMul      init      0                   ; read in aftertouch
kMul      portk     kMul, kPortTime     ; create a filtered version of kMul
; create an audio signal using the 'gbuzz' additive synthesis opcode
aSig      gbuzz     iAmp*aVol*aEnv, cpsmidinn(iNum+kPchBnd), 70, 0, kMul, giCos
          outall    aSig*6.3            ; audio to output
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
