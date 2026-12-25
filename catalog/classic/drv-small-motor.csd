<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-small-motor.csd: Small Electric Motor
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Rory Walsh - 2017
; Based on "Practical 21: Motors" from Andy Farnell's Designing Sound
; I took some liberty in the parts I didn't quite understand, so it
; may not sound as good as Andy's..

          instr     PLAYsOUND
          setksmps  1

aRotorOut, aStatorOut, aBrushOut init      0

kBrushAmp init      0.46                     ; brushAmp, 0 to 1
kRotorAmp init      0.64                     ; rotorAmp, 0 to 1
kTopRPM   =         820                      ; topRPM, 0 to 5000
kTopRPM   portk     kTopRPM, .1              ; smoothes RPM slider movement

; creates a logarithmic curve for the attack
kIndex    linseg    0, .9, 1
kRevEnv   logcurve  kIndex, 2
; creates a linear fade when the power is killed
          if release() == 1 then
kRevEnv   linsegr   1, 7*.85, .2, 7*.15, 0, 7*.15, 0.001
          endif

; creates the engine
aDrivePhasor phasor    2+kRevEnv*kTopRPM+jspline:a(10*kRevEnv, 1, 3)
aDrivePhasorMod =         aDrivePhasor*aDrivePhasor
aDrivePhasorMod =         aDrivePhasorMod*aDrivePhasorMod
aRotorOut =         ((aRotorOut+.2)*aDrivePhasorMod)*(kRotorAmp)*1.1

; noise source for brushes
aNoise    randi     1, sr/2                  ;
aBrush    butterbp  aNoise, 4000, 4000
aBrushPhasor phasor    (kTopRPM+jspline:a(10, 1, 3)*820)
aBrushPhasor =         aBrushPhasor*aBrushPhasor
aBrushPhasor =         aBrushPhasor*aBrushPhasor
aBrushOut =         aBrush*aBrushPhasor*kBrushAmp*kRevEnv

; stator noise, dropped wrap~ and cos~
aStatorOut oscili    kRevEnv, kRevEnv*kTopRPM*4, 2, .5
aStatorOut =         (aStatorOut*aStatorOut)+1
aStatorOut =         1-((aStatorOut+1)-.5)
aStatorOut =         aStatorOut*.2*.6

; plastic casing. AF used an FM technique to create this
; type of resonance. I've used a simple additive synthesis model.
kDrivePhasor downsamp  aDrivePhasor
aBuzz1    vco2      kDrivePhasor*.1/10, 178
aBuzz2    vco2      kDrivePhasor*.1/10, 178+.2
aOut      =         (aBuzz1+aBuzz2)*kRevEnv  ; butterhp (aBuzz1+aBuzz2)/2, 180

aMix      =         ((aOut+aStatorOut+aBrushOut+aRotorOut)/4)*kRevEnv
          outs      aMix*5.7, aMix*5.7

; create unique file name for recorded

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 -16 0 2048 -6 1
f 2 0 4096 10 1
i "PLAYsOUND" 0 6
i "PLAYsOUND" 8 3
e 14
</CsScore>
</CsoundSynthesizer>
