<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-long-release.csd: Extra Time after the Key
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                           ; Complex ADSR w/MIDI events

inum      =         p4
icps      =         cpsmidinn(p4)
iamp      =         .247*p5/127
kvol      init      0.787402                                    ; controller 7, 0 to 1
kchor     init      1                                           ; controller 73, 1 to 4

; [Complex Env]
          xtratim   1                                           ; extra-time, i.e. release dur
krel      init      0
krel      release                                               ; outputs release-stage flag (0 or 1 values)

          if (krel > .5) kgoto rel                              ; if in release-stage goto release section
kmp1      linseg    0, .03, 1, .05, 1, .07, 0, .08, .5, 4, 1, 50, 1 ; Attack/Sustain
kmp       =         kmp1*iamp
          kgoto done

; [Release]

rel:
kmp2      linseg    1, .3, .2, .7, 0
kmp       =         kmp1*kmp2*iamp

done:
a1        oscili    kmp, icps, 1
a2        oscili    kmp, icps+kchor, 1
amix      =         a1+a2
          outs      amix*kvol, amix*kvol

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; GEN10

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
