<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-analog-bass.csd: Dr.C: Thick Analog Bass
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Global sine table for oscillators
gisine    ftgen     0, 0, 4096, 10, 1

; Global audio buses for reverb
gaRvbL    init      0
gaRvbR    init      0

; Master reverb instrument
          instr     99
aWetL, aWetR reverbsc  gaRvbL, gaRvbR, 0.88, 8000
          outs      (aWetL * 0.5)*4.2, (aWetR * 0.5)*4.2
gaRvbL    =         0
gaRvbR    =         0
          endin

; Bass voice instrument
          instr     1
iFreq     =         cpsmidinn(p4)
iAmp      =         p5
iRvb      =         p6                                          ; Reverb send amount (0..1)

; Oscillator 1: Saw wave
aOsc1     poscil    0.6, iFreq * 0.998, gisine
; Oscillator 2: Slightly detuned saw wave
aOsc2     poscil    0.6, iFreq * 1.002, gisine

aMix      =         (aOsc1 + aOsc2) * 0.5

; Amplitude envelope
kEnvAmp   linsegr   0, 0.01, 1, p3 - 0.02, 0.8, 0.01, 0.001

; Filter cutoff envelope (ADSR for sweep)
kEnvFilt  expsegr   0.001, 0.05, 1, p3 - 0.1, 0.5, 0.05, 0.001
kFiltCutoff =         (kEnvFilt * 0.8 + 0.2) * (iFreq * 4) + 100 ; Sweep from low to higher, relative to note freq
kFiltRes  =         0.8                                         ; High resonance for squelchy sound

; Moog ladder filter
aFilt     moogladder aMix * kEnvAmp, kFiltCutoff, kFiltRes

aL, aR    pan2      aFilt, 0.5
gaRvbL    =         gaRvbL + aL * iRvb
gaRvbR    =         gaRvbR + aR * iRvb
          outs      aL*4.2, aR*4.2
          endin
</CsInstruments>
<CsScore>
i 99 0   40
i 1  0   1.5 40 0.6 0.2  ; C2
i 1  1.5 1.5 45 0.6 0.2  ; F2
i 1  3   1.5 47 0.6 0.2  ; G2
i 1  4.5 1.5 40 0.6 0.2  ; C2
e
</CsScore>
</CsoundSynthesizer>
