<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-ks-resonator.csd: Karplus-Strong as a Room
; Phil Thomson. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ainL      diskin2   "fox.wav", 1, 0, 1          ; the live input
ainR      =         ainL
ainL      dcblock   ainL
ainR      dcblock   ainR

; STEREO SAMPLING INSTRUMENT WITH KARPLUS-STRONG WAVEGUIDE RESONATORS
; Phil Thomson (Jul 03)
; Based on:
; "Playing Samples + Resonator"
; Barry Truax Nov/00
idur      =         p3
iamp      =         p4
iresfrq   =         261.6                       ; iresfreq is the resonant frequency assigned to the left channel
idelt     =         (1/iresfrq)-1/(2*sr)-.0002  ; .00433411
ifeed     =         p6
iresfrq2  =         523.3                       ; iresfreq is the resonant frequency assigned to the left channel
idelb     =         (1/iresfrq2)-1/(2*sr)-.0002 ; iresfreq2 is the res freq for right channel
ifeed2    =         p8
icut      =         p9
afilt     init      0                           ; This line initializes the afilt variable
afilt2    init      0                           ; This line initializes the afilt2 variable
aL        =         ainL
aR        =         ainR
asigL     =         aL*iamp
asigR     =         aR*iamp
asum      =         asigL+(afilt*ifeed)         ; sum of asigL and afilt (filter output)
asumR     =         asigR+(afilt2*ifeed2)
adel      delay     asum, idelt                 ; delay time is the inverse of the required
; fundamental freq (wavelength, proportional to time, is the inverse of frequency)
adelb     delay     asumR, idelb
afilt     tone      adel, icut                  ; afilt is the delayed signal, passed
; through a low-pass filter
afilt2    tone      adelb, icut
aoutL     atone     afilt, 30                   ; high-pass to attenuate DC offset
aoutR     atone     afilt2, 30
          outs      aoutL*.26, aoutR*.26

          endin
</CsInstruments>
<CsScore>
i 1 0 30 1 220 0.999 440 0.99 4000
</CsScore>
</CsoundSynthesizer>
