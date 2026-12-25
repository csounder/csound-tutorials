<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-bell-pad-keys.csd: Bell Pad
; Jonathan Bailey. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; global reverb var
garvb     init      0

; two foscil bell sound++
          instr     1
; init midi params
iamp      =         .061*p5/127
icps      =         cpsmidinn(p4)
ifn       =         1

; init my control values

; control params for a midi env generator (madsr)
iatk      =         1.05748   ; controller 32, 0.1 to 2.0
idec      =         1.05748   ; controller 33, 0.1 to 2.0
isus      =         0.503937  ; controller 5, 0.0 to 1.0
irel      =         0.503937  ; controller 6, 0.0 to 1.0

ipan      =         0.503937  ; controller 71, 0.0 to 1.0
ipanlfo   =         5.03937   ; controller 74, 0.0 to 10.0
ipitchlfo =         5.82677   ; controller 52, 0.0 to 10.0
iverb     =         0.582677  ; controller 83, 0.0 to 1.0

; lforate midic7
; create a midi asdr envelope
; syntax: kres madsr iatt, idec, islev, irel [, idel] [, ireltim]
kenv      madsr     iatk, idec, isus, irel

; add a little vibrato to my bell after a few seconds
; kvibenv expon 0.001, 3, 1.0  (not really working but sounds cool, kind of like expon AM)
; need to use a midi envelope here
kvib      oscil     1, ipitchlfo, 1

; clangorous kind of bell sound
; syntax: ares foscil xamp, kcps, xcar, xmod, kndx, ifn [, iphs]
abell1    foscil    kenv*iamp, icps+kvib, 1, 2.15, 2, ifn
abell2    foscil    kenv*iamp, icps, 1, 3.25, 2, ifn

; pan control 0.0 is hard left, 1.0 is hard right
asig      =         abell1+abell2
          outs      asig*(1-ipan), asig*ipan
garvb     =         garvb+(asig*iverb)

          endin

; stealing dr b's reverb
          instr     199
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb, arvb
garvb     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1

i 199 0 14 1.3 .1  ; turn on my reverb for that hour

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
</CsScore>
</CsoundSynthesizer>
