<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2903.csd: Analog Synthesizer with a Sub-Oscillator
; Michael A. Pocino. From The Csound Book, chapter 29. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr    2903     ; MY SHOT AT A SIMULATED ANALOG SYNTH
ilforate  =        5.1      ; LFO SPEED IN HZ
ilfodelay =        0        ; TIME BEFORE LFO STARTS, IN SECONDS
ilfopitch =        0        ; EFFECT LFO HAS ON PITCH (FROM 0 TO 1)
isawlvl   =        0.75     ; LEVEL OF SAWTOOTH WAVEFORM
isublvl   =        0.5      ; LEVEL OF SUB WAVEFORM
idetune   =        0.005    ; HOW MUCH TO DETUNE SUB FROM SAWTOOTH
inoislvl  =        0        ; LEVEL OF RANDOM NOISE GENERATOR
ihpffrq   =        0        ; CUTOFF OF GLOBAL HIGHPASS FILTER
ivcffrq   =        600      ; CUTOFF OF GLOBAL LOWPASS FILTER
ires      =        0        ; RESONANCE LEVEL (NEEDS TO BE REALLY LOW LIKE 0.001)
ienvflt   =        100      ; MAX CHANGE IN LPF CUTOFF BY ENVELOPE
ilfoflt   =        50       ; MAX CHANGE IN LPF CUTOFF BY LFO
ikbdflt   =        0.1      ; RELATIVE CHANGE IN LPF CUTOFF TO PITCH
iatt      =        0.2      ; ATTACK LENGTH COMPARED TO NOTE DURATION
idec      =        0.1      ; DECAY LENGTH COMPARED TO NOTE DURATION
isus      =        0.8      ; SUSTAIN LEVEL (1 IS FULL STRENGTH)
irel      =        0.2      ; RELEASE LENGTH COMPARED TO NOTE DURATION
isteady   =        1-(iatt+idec+irel) ; LENGTH OF SUSTAIN LEVEL
; THE OSCILLATORS
klfoenv   linseg   0, ilfodelay/2, 0, ilfodelay/2, 1, 1, 1
klfo      oscil    klfoenv, ilforate, 1
asaw      oscili   isawlvl, p5*(1+klfo*ilfopitch), 3
asub      oscil    isublvl, p5/2*(1+idetune)*(1+klfo*ilfopitch), 4
anoise    rand     inoislvl
awaves    =        asaw+asub+anoise
; THE ENVELOPE
kenv      linseg   0, p3*iatt, 1, p3*idec, isus, p3*isteady, isus, p3*irel, 0
; THE FILTERS
ahpfed    atone    awaves, ihpffrq
klpfcut   =        ivcffrq+p5*ikbdflt+ienvflt*kenv+ilfoflt*klfo
alpfed    tone     ahpfed, klpfcut
aresond   reson    ahpfed*ires, klpfcut, klpfcut/10
          outall   p4*kenv*(alpfed+aresond)
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1                  ; sine wave for the LFO
f3   0  1024  7 -1 1024 1           ; sawtooth waveform
f4   0  1024  7 -1 512 -1 0 1 512 1 ; square wave for the sub-oscillator

; ins   strt  dur  amp   freq
i 2903  0     6    0.18  110
i 2903  0     6    0.18  165
i 2903  1     5    0.18  55
i 2903  1     5    0.12  440
i 2903  1     5    0.12  220
i 2903  1     5    0.12  660
i 2903  1     5    0.12  330
i 2903  6     6    0.18  87
i 2903  6     6    0.18  131
i 2903  6     6    0.18  44
i 2903  6     6    0.12  349
i 2903  6     6    0.12  523
i 2903  6     3    0.12  262
i 2903  9     3    0.12  294
i 2903  12    3    0.12  330
i 2903  12    6    0.18  110
i 2903  12    6    0.18  165
i 2903  12    6    0.18  55
i 2903  12    6    0.12  440
i 2903  12    6    0.12  220
i 2903  12    6    0.12  660
</CsScore>
</CsoundSynthesizer>
