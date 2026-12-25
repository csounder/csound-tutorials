<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-technetium.csd: Technetium
; Trev Wignall. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     120

ikoct     =         2                ; Range of 1 octave, that's plenty. I tried getting it to work on pitch bend wheel by using mathematical expressions but I wasn't able to figure out on that worked. I did have some idea of how to do it, but wasn't quite sure what I was actually doing...
kfratio   init      1+(ikoct-(1))*0  ; controller 1, 1 to ikoct
ifrq      =         cpsmidinn(p4)
ifun      =         1
icar      =         .5
imod      =         1.333
imindex   =         .75

; cable     LFO amp   freq    type  I need to figure out how to scale this LFO such that it doesn't change with range.
klfo      lfo       7.5, 6

; pseudo random panning with different values each time. (Seed value) The next step is constructing an equal power pan, and putting a 1 pole LP over this to smooth out the changes in the panning itself. But for now, enjoy tweaking the rate of panning!
kspeed    init      5.25             ; controller 2, .5 to 10
krndpn    randh     1, kspeed, 10

; I might switch these foscils out for something else. They get rather dirty outside of a range of two octaves.
; Connection    Type    Amp       Freq                     Car Freq     Mod Freq     Mod Index   Function
asig3     foscil    .0522, ifrq*kfratio*.995+(klfo+.5), icar, imod, imindex, ifun

asig2     foscil    .0522, ifrq*kfratio*1.005+(klfo+.5), icar, imod, imindex, ifun

asig1     foscil    .0522, ifrq*kfratio+klfo, icar, imod, imindex, ifun

; MIDI Gate Type  Start  Rise  Sus  Decay  Finish
kmgate    linsegr   0, .01, 1, .01, 0

amix      =         asig1+asig2+asig3
; (1- Trick)
          outs      amix*krndpn*kmgate, amix*(1-krndpn)*kmgate

garvb     =         garvb+(amix*.5)

          endin

; Space
          instr     999

idur      =         5
ifblvl    =         .91
ifco      =         5000

arvbL, arvbR reverbsc  garvb, garvb, ifblvl, ifco
          outs      arvbL, arvbR

garvb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062

i 999 0 14

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 120 0   0.66 48 100
i 120 0.6 0.66 55 80
i 120 1.2 0.66 60 90
i 120 1.8 0.66 63 85
i 120 2.4 0.66 67 95
i 120 3   0.66 72 110
i 120 3.6 0.66 70 90
i 120 4.2 1.32 67 80
i 120 5.4 3    48 85
i 120 5.4 3    60 85
i 120 5.4 3    63 85
i 120 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
