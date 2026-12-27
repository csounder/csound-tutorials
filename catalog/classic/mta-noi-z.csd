<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-noi-z.csd: mta-noi-z
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkCutoff1 init      20000                 ; Set 1: Cutoff, 1 to 20000
gkResonance1 init      0.1                ; Set 1: Resonance, 0 to 50
gkCutoff2 init      20000                 ; Set 2: Cutoff, 1 to 20000
gkResonance2 init      0.1                ; Set 2: Resonance, 0 to 50
gkDensity init      1000                  ; Density, 1 to 20000
gkMod1FRQ init      1                     ; Modulator 1: Speed, 0.001 to 100
gkMod2FRQ init      1                     ; Modulator 2: Speed, 0.001 to 100
gkPanX    init      0.5                   ; Pan: X, 0 to 1
gkPanY    init      0.5                   ; Pan: Y, 0 to 1
gkGain    init      0.5                   ; Gain, 0 to 1
gkMod1toCTF1 init      0                  ; Set 1: Modulator 1 to cutoff, 0 to 1
gkMod1toCTF2 init      0                  ; Set 2: Modulator 1 to cutoff, 0 to 1
gkMod1toRes1 init      0                  ; Set 1: Modulator 1 to resonance, 0 to 1
gkMod1toRes2 init      0                  ; Set 2: Modulator 1 to resonance, 0 to 1
gkMod1toDense init      0                 ; Modulator 1: To density, 0 to 1
gkMod1toFRQ1 init      0                  ; Set 1: Modulator 1 to speed, 0 to 1
gkMod1toFRQ2 init      0                  ; Set 2: Modulator 1 to speed, 0 to 1
gkMod1toAZ init      0                    ; Modulator 1: To angle, 0 to 1
gkMod1toHeight init      0                ; Modulator 1: To height, 0 to 1
gkSmoothing1 init      0                  ; Set 1: Smoothing, 0 to 2
gkMod2toCTF1 init      0                  ; Set 1: Modulator 2 to cutoff, 0 to 1
gkMod2toCTF2 init      0                  ; Set 2: Modulator 2 to cutoff, 0 to 1
gkMod2toRes1 init      0                  ; Set 1: Modulator 2 to resonance, 0 to 1
gkMod2toRes2 init      0                  ; Set 2: Modulator 2 to resonance, 0 to 1
gkMod2toDense init      0                 ; Modulator 2: To density, 0 to 1
gkMod2toFRQ1 init      0                  ; Set 1: Modulator 2 to speed, 0 to 1
gkMod2toFRQ2 init      0                  ; Set 2: Modulator 2 to speed, 0 to 1
gkMod2toAZ init      0                    ; Modulator 2: To angle, 0 to 1
gkMod2toHeight init      0                ; Modulator 2: To height, 0 to 1
gkSmoothing2 init      0                  ; Set 2: Smoothing, 0 to 2
gkFilterRouting init      1               ; Filter: Routing, 1 to 2: NOIZ | NOIZ+Inputs
gkFilter1Type init      1                 ; Filter: Filter 1Type, 1 to 4: LPF | HPF | BRF | BPF
gkFilter2Type init      1                 ; Filter: Filter 2Type, 1 to 4: LPF | HPF | BRF | BPF
gkPanRouting init      1                  ; Pan: Routing, 1 to 2: NOIZ | NOIZ+Inputs
          instr     1

kfreq1    =         gkCutoff1
kres1     =         gkResonance1
kfreq2    =         gkCutoff2
kres2     =         gkResonance2
kdensity  =         gkDensity
kmdensity1 =         gkMod1FRQ
kmdensity2 =         gkMod2FRQ
kaz       =         gkPanX
kheight   =         gkPanY
; kaz chnget "Azimuth"
kgain     =         gkGain
kMod1toCTF1 =         gkMod1toCTF1
kMod1toCTF1 portk     kMod1toCTF1, 0.001
kMod1toCTF2 =         gkMod1toCTF2
kMod1toCTF2 portk     kMod1toCTF2, 0.001
kMod1toRes1 =         gkMod1toRes1
kMod1toRes1 portk     kMod1toRes1, 0.001
kMod1toRes2 =         gkMod1toRes2
kMod1toRes2 portk     kMod1toRes2, 0.001
kMod1toDense =         gkMod1toDense
kMod1toDense portk     kMod1toDense, 0.001
kMod1toFRQ1 =         gkMod1toFRQ1
kMod1toFRQ1 portk     kMod1toFRQ1, 0.001
kMod1toFRQ2 =         gkMod1toFRQ2
kMod1toFRQ2 portk     kMod1toFRQ2, 0.001
kMod1toAZ =         gkMod1toAZ
kMod1toAZ portk     kMod1toAZ, 0.001
kMod1toHeight =         gkMod1toHeight
kMod1toHeight portk     kMod1toHeight, 0.001
kporttime1 =         gkSmoothing1

kMod2toCTF1 =         gkMod2toCTF1
kMod2toCTF1 portk     kMod2toCTF1, 0.001
kMod2toCTF2 =         gkMod2toCTF2
kMod2toCTF2 portk     kMod2toCTF2, 0.001
kMod2toRes1 =         gkMod2toRes1
kMod2toRes1 portk     kMod2toRes1, 0.001
kMod2toRes2 =         gkMod2toRes2
kMod2toRes2 portk     kMod2toRes2, 0.001
kMod2toDense =         gkMod2toDense
kMod2toDense portk     kMod2toDense, 0.001
kMod2toFRQ1 =         gkMod2toFRQ1
kMod2toFRQ1 portk     kMod2toFRQ1, 0.001
kMod2toFRQ2 =         gkMod2toFRQ2
kMod2toFRQ2 portk     kMod2toFRQ2, 0.001
kMod2toAZ =         gkMod2toAZ
kMod2toAZ portk     kMod2toAZ, 0.001
kMod2toHeight =         gkMod2toHeight
kMod2toHeight portk     kMod2toHeight, 0.001
kporttime2 =         gkSmoothing2

ainL      diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_1   =         ainL
ainR      diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_2   =         ainR

; Modulators
kdmod1    randh     1, kmdensity1         ; Dummy Mod
kdmod1    =         kdmod1 + 0.5
kdmod1    portk     kdmod1, kporttime1
kdmod2    randh     1, kmdensity2, 2      ; Dummy Mod
kdmod2    =         kdmod2 + 0.5
kdmod2    portk     kdmod2, kporttime2

kmod1ds   scale     kdmod1, 0, 1
kmod2ds   scale     kdmod2, 0, 1

kMod1toFRQ1 ntrpol    k(1), kmod1ds, kMod1toFRQ1
kMod1toFRQ2 ntrpol    k(1), kmod1ds, kMod1toFRQ2
kMod2toFRQ1 ntrpol    k(1), kmod2ds, kMod2toFRQ1
kMod2toFRQ2 ntrpol    k(1), kmod2ds, kMod2toFRQ2

kmdense1  =         kmdensity1 * kMod1toFRQ1 * kMod2toFRQ1
kmdense2  =         kmdensity2 * kMod1toFRQ2 * kMod2toFRQ2

kmod1     randh     1, kmdense1
kmod1     =         abs(kmod1)
kmod1     portk     kmod1, kporttime1

kmd2      randh     1, kmdense2, 2
kmod2     =         abs(kmd2)
kmod2     portk     kmod2, kporttime2

kmodz1    scale     kmod1, 180, -180
kmodz2    scale     kmod2, 180, -180
kmodh1    scale     kmod1, 40, -40
kmodh2    scale     kmod2, 40, -40
kmod1s    scale     kmod1, 1, 0
kmod2s    scale     kmod2, 1, 0

; 1
kMod1toCTF1 ntrpol    k(1), kmod1, kMod1toCTF1
kMod1toCTF2 ntrpol    k(1), kmod1, kMod1toCTF2
kMod1toAZ ntrpol    k(0), kmodz1, kMod1toAZ
kMod1toHeight ntrpol    k(0), kmodh1, kMod1toHeight
kMod1toDense ntrpol    k(1), kmod1s, kMod1toDense
kMod1toRes1 ntrpol    k(1), kmod1s, kMod1toRes1
kMod1toRes2 ntrpol    k(1), kmod1s, kMod1toRes2
; 2
kMod2toCTF1 ntrpol    k(1), kmod2, kMod2toCTF1
kMod2toCTF2 ntrpol    k(1), kmod2, kMod2toCTF2
kMod2toAZ ntrpol    k(0), kmodz2, kMod2toAZ
kMod2toHeight ntrpol    k(0), kmodh2, kMod2toHeight
kMod2toDense ntrpol    k(1), kmod2s, kMod2toDense
kMod2toRes1 ntrpol    k(1), kmod2s, kMod2toRes1
kMod2toRes2 ntrpol    k(1), kmod2s, kMod2toRes2

kdens     =         kdensity * kMod1toDense * kMod2toDense
kfreq1    =         kfreq1 * kMod1toCTF1 * kMod2toCTF1
kfreq2    =         kfreq2 * kMod1toCTF2 * kMod2toCTF2
kaz       =         0 + kMod2toAZ + kMod1toAZ
kheight   =         0 + kMod2toHeight + kMod1toHeight
kres1     =         kres1 * kMod1toRes1 * kMod2toRes1
kres2     =         kres2 * kMod1toRes2 * kMod2toRes2

anoiz     dust2     .5, kdens
anoiz     ntrpol    a(0), anoiz, kgain

; Filters

          if gkFilterRouting == 1 then    ; just noise

ahp1, alp1, abp1, abr1 svn       anoiz, kfreq1, kres1, 0.125
afiltL1   =         ainL
afiltR1   =         ainR

          if gkFilter1Type == 1 then      ; LPF
afiltn1   =         alp1
          elseif gkFilter1Type == 2 then  ; HPF
afiltn1   =         ahp1
          elseif gkFilter1Type == 3 then  ; BR
afiltn1   =         abr1
          elseif gkFilter1Type == 4 then  ; BP
afiltn1   =         abp1
          endif

ahp2, alp2, abp2, abr2 svn       afiltn1, kfreq2, kres2, 0.125
afiltL2   =         afiltL1
afiltR2   =         afiltR1

          if gkFilter2Type == 1 then      ; LPF
afiltn2   =         alp2
          elseif gkFilter2Type == 2 then  ; HPF
afiltn2   =         ahp2
          elseif gkFilter2Type == 3 then  ; BR
afiltn2   =         abr2
          elseif gkFilter2Type == 4 then  ; BP
afiltn2   =         abp2
          endif

          else                            ; noise + ins

ahp1, alp1, abp1, abr1 svn       anoiz, kfreq1, kres1, 0.125
ahpL1, alpL1, abpL1, abrL1 svn       ainL, kfreq1, kres1, 0.125
ahpR1, alpR1, abpR1, abrR1 svn       ainR, kfreq1, kres1, 0.125

          if gkFilter1Type == 1 then      ; LPF
afiltn1   =         alp1
afiltL1   =         alpL1
afiltR1   =         alpR1
          elseif gkFilter1Type == 2 then  ; HPF
afiltn1   =         ahp1
afiltL1   =         ahpL1
afiltR1   =         ahpR1
          elseif gkFilter1Type == 3 then  ; BR
afiltn1   =         abr1
afiltL1   =         abrL1
afiltR1   =         abrR1
          elseif gkFilter1Type == 4 then  ; BP
afiltn1   =         abp1
afiltL1   =         abpL1
afiltR1   =         abpR1
          endif

ahp2, alp2, abp2, abr2 svn       afiltn1, kfreq2, kres2, 0.125
ahpL2, alpL2, abpL2, abrL2 svn       afiltL1, kfreq2, kres2, 0.125
ahpR2, alpR2, abpR2, abrR2 svn       afiltR1, kfreq2, kres2, 0.125

          if gkFilter2Type == 1 then      ; LPF
afiltn2   =         alp2
afiltL2   =         alpL2
afiltR2   =         alpR2
          elseif gkFilter2Type == 2 then  ; HPF
afiltn2   =         ahp2
afiltL2   =         ahpL2
afiltR2   =         ahpR2
          elseif gkFilter2Type == 3 then  ; BR
afiltn2   =         abr2
afiltL2   =         abrL2
afiltR2   =         abrR2
          elseif gkFilter2Type == 4 then  ; BP
afiltn2   =         abp2
afiltL2   =         abpL2
afiltR2   =         abpR2
          endif
          endif

          if gkPanRouting == 1 then       ; Noise
aout      =         afiltn2
aoutL, aoutR hrtfmove2 aout, kaz, kheight, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
aoutL     =         aoutL + afiltL2
aoutR     =         aoutR + afiltR2
          else
aout      =         afiltn2 + afiltL2 + afiltR2
aoutL, aoutR hrtfmove2 aout, kaz, kheight, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
          endif

aoutL     compress2 aoutL, aoutL, -200, -1, -1, 200, 0.00001, 0.00001, 0.00001
aoutR     compress2 aoutR, aoutR, -200, -1, -1, 200, 0.00001, 0.00001, 0.00001

          outs      aoutL, aoutR
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
