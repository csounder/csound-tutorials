<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-signum-welsh.csd: Signum: a Sine Becomes a Switch
; tgrey. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by tgrey - 2020

          instr     1
iFreq     =         p4
iMode     =         p5

; generate a sine lfo @5hz
kMod      lfo       1, 5

; if p5 is non-zero, take the negative/positive sign of the lfo
; this squares off the lfo!
          if(iMode!=0) then
kMod      signum    kMod
          endif

; gerate signal with modulation included
aSig      poscil    kMod, iFreq

          outs      aSig*.85, aSig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 .5 440 0
i 1 + .  550 0
i 1 + .  660 1  ; this event gets "squared" modulation due to non-zero p5
</CsScore>
</CsoundSynthesizer>
