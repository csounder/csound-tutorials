<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-gunshot.csd: Gunshot and Echo
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
          seed      0

; GunShot.csd
; Written by Rory Walsh, 2016.

; instrument 1 is always on. It waits for channel data to change
; and then acts accordingly.

; very simple implementation of a gunshot...
          instr     FIRE_GUN
iDur1     =         0.020
k1        line      10000, iDur1, 100
aShellBurst oscil     .25, k1
kEnv1     linseg    1, iDur1, 1, 0, 0, 1, 0
aShellBurst =         aShellBurst*kEnv1

iDur2     =         0.030
k1        line      100, iDur2, 100
aExitBurst oscil     .25, k1
kEnv2     linseg    1, iDur2, 1, 0, 0, 1, 0
aExitBurst =         aExitBurst*kEnv2

iDur3     =         .200  ; Noise level, 0 to 1
aEnv      expon     .4, iDur3, 0.0001
aEnv2     expon     1, 10*.3, 0.0001
aNoiseBurst noise     1, 0
aLowpass  butterlp  aNoiseBurst, 300
aLowNoise =         aLowpass*aEnv2

aNoiseBurst =         aNoiseBurst*aEnv

          outs      (aNoiseBurst+aLowNoise)*.72, (aNoiseBurst+aLowNoise)*.72
aBurstMix =         aShellBurst+aExitBurst
          outs      aBurstMix*.72, aBurstMix*.72

a1        reson     aNoiseBurst, 300+rnd31:i(200, 1, 1), 200
a2        reson     aNoiseBurst, 500+rnd31:i(200, 1, 1), 400
a3        reson     aNoiseBurst, 700+rnd31:i(200, 1, 1), 600
a4        reson     aNoiseBurst, 900+rnd31:i(200, 1, 1), 800

a5        reson     aNoiseBurst, 2200+rnd31:i(1000, 1, 1), 2200
a6        reson     aNoiseBurst, 2400+rnd31:i(1000, 1, 1), 2400
a7        reson     aNoiseBurst, 2600+rnd31:i(1000, 1, 1), 2600
a8        reson     aNoiseBurst, 2800+rnd31:i(1000, 1, 1), 2800

aResonanceMix =         (a1+a2+a3+a4+a5+a6+a7+a8)
aBalance  balance   aResonanceMix, aNoiseBurst
          outs      aBalance*.72, aBalance*.72
          endin
</CsInstruments>
<CsScore>
i "FIRE_GUN" 0   3
i "FIRE_GUN" 2   3
i "FIRE_GUN" 2.4 3
i "FIRE_GUN" 2.8 3
i "FIRE_GUN" 5   3
e 9
</CsScore>
</CsoundSynthesizer>
