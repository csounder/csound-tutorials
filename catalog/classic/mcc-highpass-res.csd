<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-highpass-res.csd: Highpass, Gentle or Steep
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          instr     1
kporttime linseg    0, 0.001, 0.05
; READ IN WIDGETS
kcf       =         1500                ; Frequency, 20 to 20000
kres      init      0                   ; Resonance, 0 to 1
kmix      init      1                   ; Mix, 0 to 1
ksteepness init      0                  ; 12d b/oct
kResType  init      0                   ; Resonant
klevel    =         1                   ; Level, 0 to 1
klevel    portk     klevel, kporttime
alevel    interp    klevel
kcf       portk     kcf, kporttime
acf       interp    kcf
; INPUT
kinput    init      1                   ; Input, 1 to 3: Live | Tone | Noise
          if kinput=1 then
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL
          elseif kinput=2 then
aL        vco2      0.2, 100
aR        =         aL
          else
aL        pinkish   0.2
aR        pinkish   0.2
          endif
; FILTER
          if ksteepness==0&&kResType!=1 then
aFiltL    atone     aL, kcf
aFiltR    atone     aR, kcf
          elseif ksteepness==1&&kResType!=1 then
aFiltL    buthp     aL, acf
aFiltR    buthp     aR, acf
          elseif kResType==1 then
aFiltL    bqrez     aL, acf, 1+(kres*40), 1
aFiltR    bqrez     aR, acf, 1+(kres*40), 1
          endif
aL        ntrpol    aL, aFiltL, kmix
aR        ntrpol    aR, aFiltR, kmix
          outs      (aL*alevel)*2.2, (aR*alevel)*2.2
          endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
