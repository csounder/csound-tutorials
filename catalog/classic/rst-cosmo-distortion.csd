<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-distortion.csd: COSMO: Distortion
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Distortion - 1 in / 1 out

          opcode    Distortion, a, akkkkO

ain, klevel, kdrive, ktone, kmix, kmode xin                 ; READ IN INPUT ARGUMENTS

klevel    scale     klevel, 0.8, 0
kdrive    expcurve  kdrive, 10
kdrive    scale     kdrive, 0.5, 0.01
kLPF      expcurve  ktone, 30
kLPF      scale     kLPF, 12000, 200

          if 1 == 1 then
Slev      sprintfk  "Dist level: %f", klevel
Sdrive    sprintfk  "Dist drive: %f", kdrive
Stone     sprintfk  "Dist tone: %fHz", kLPF
Smix      sprintfk  "Dist mix: %f", kmix
          endif

klevel    port      klevel, 0.01
kdrive    port      kdrive, 0.01
kLPF      port      kLPF, 0.1

aOut      init      0

; Distort1 + LPF18

          if kmode == 0 then
kGainComp1 logcurve  ktone, 700                             ; LOGARITHMIC RESCALING OF ktone TO CREAT A GAIN COMPENSATION VARIABLE FOR WHEN TONE IS LOWERED
kGainComp1 scale     kGainComp1, 1, 5                       ; RESCALE GAIN COMPENSATION VARIABLE

kpregain  =         (kdrive*100)                            ; DEFINE PREGAIN FROM kdrive
kpostgain =         0.5 * (((1-kdrive) * 0.4) + 0.6)        ; DEFINE POSTGAIN FROM kdrive

aDist     distort1  ain*(32768/0dbfs), kpregain, kpostgain, 0, 0 ; CREATE DISTORTION SIGNAL
aDist     lpf18     aDist/(32768/0dbfs), kLPF, 0.3, kdrive  ; LOWPASS FILTER DISTORTED SIGNAL

aOut      ntrpol    ain, (aDist*klevel*kGainComp1), kmix    ; RESCALE WITH USER LEVEL CONTROL AND GAIN COMPENSATION
          endif

          xout      aOut
          endop

; Distortion - 1 in / 2 out

          opcode    Distortion, aa, akkkkO

ain, klevel, kdrive, ktone, kmix, kmode xin

aOutL     Distortion ain, klevel, kdrive, ktone, kmix, kmode
aOutR     Distortion ain, klevel, kdrive, ktone, kmix, kmode

          xout      aOutL, aOutR
          endop

; Distortion - 2 in / 2 out

          opcode    Distortion, aa, aakkkkO

ainL, ainR, klevel, kdrive, ktone, kmix, kmode xin

aOutL     Distortion ainL, klevel, kdrive, ktone, kmix, kmode
aOutR     Distortion ainR, klevel, kdrive, ktone, kmix, kmode

          xout      aOutL, aOutR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1                      ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                                     ; Mix, 0 to 1

; Use analog input 1 to control Drive
kDrive    init      0.5                                     ; Drive, 0 to 1

; Use analog input 2 to control Tone
kTone     init      0.5                                     ; Tone, 0 to 1

; Use analog input 3 to control Gain
kGain     init      0.8                                     ; Gain, 0 to 1

; All arguments are normalized (0-1)

; Distortion Arguments: Level, Drive, Tone, Dry/wet mix
; Distortion Defaults: 0.6, 0.3, 0.8, 1

aL, aR    Distortion aL, aR, .6, kDrive, kTone, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
