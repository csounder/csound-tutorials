<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04f01.csd: From Grains to Tone, One Grain per Note
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Iain McCurdy

giSine    ftgen     0, 0, 4096, 10, 1

          instr     1
kRate     expon     p4, p3, p5                       ; rate of grain generation created as an exponential function from p-field values
kTrig     metro     kRate                            ; a trigger to generate grains
kDur      expon     p6, p3, p7                       ; grain duration is created as a exponential funcion from p-field values
kForm     expon     p8, p3, p9                       ; formant is created as an exponential function from p-field values
; p1 p2 p3   p4
          schedkwhen kTrig, 0, 0, 2, 0, kDur, kForm  ; trigger a note(grain) in instr 2
; print data to terminal every 1/2 second
          endin

          instr     2
iForm     =         p4
aEnv      linseg    0, 0.005, 0.2, p3-0.01, 0.2, 0.005, 0
aSig      poscil    aEnv, iForm, giSine
          outall    aSig
          endin
</CsInstruments>
<CsScore>
; p4 = rate begin
; p5 = rate end
; p6 = duration begin
; p7 = duration end
; p8 = formant begin
; p9 = formant end
; p1 p2 p3 p4 p5  p6   p7   p8  p9
i 1  0  30 1  100 0.02 0.02 400 400  ; demo of grain generation rate
i 1  31 10 10 10  0.4  0.01 400 400  ; demo of grain size
i 1  42 20 50 50  0.02 0.02 100 5000  ; demo of changing formant
e
</CsScore>
</CsoundSynthesizer>
