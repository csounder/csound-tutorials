<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-dropouts.csd: Sound, Effect, Silence
; Enrico Francioni. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; header

          instr     1                                           ; signal processing

ktinstr   timeinsts

kin       init      0                                           ; in

          if kin == 0 then
aSIG      soundin   "demo.wav"
          else
aSIG      diskin2   "fox.wav", 1, 0, 1                          ; the live input
          endif

; SILENCE
          if (ktinstr >= 0) && (ktinstr < 3) then
kgaincb   =         0

; SOUND + FX
          elseif (ktinstr >= 3) && (ktinstr < 6) then
aosc      oscili    2, 300, 1
aRM       =         aSIG*(aosc*4)                               ; re-modulation signal (RM)
kgaincb   =         1

; SILENCE
          elseif (ktinstr >= 6) && (ktinstr <= 10) then
kgaincb   =         0

          endif

          outs      (aRM*kgaincb*.3)*.75, (aSIG*kgaincb*.3)*.75 ; output signal: the left channel signal+FX, the original signal in the right channel

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; function for the re-modulation (RM)
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
